<?php

namespace Tests\Feature;

use App\Page;
use App\TransparencyDocument;
use App\User;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\Storage;
use Tests\TestCase;

class TransparencyDocumentTest extends TestCase
{
    protected function setUp(): void
    {
        parent::setUp();

        // Isolate these feature tests from existing MySQL schemas and data.
        config([
            'database.default' => 'sqlite',
            'database.connections.sqlite.database' => ':memory:',
        ]);
        $this->artisan('migrate', ['--path' => [
            'database/migrations/2014_10_12_000000_create_users_table.php',
            'database/migrations/2024_01_01_000001_create_pages_table.php',
            'database/migrations/2026_11_19_000001_create_transparency_documents_table.php',
        ]])->assertExitCode(0);
        Schema::table('users', function (Blueprint $table) {
            $table->string('role')->default(User::ROLE_AUTHOR);
        });
    }

    public function test_admin_can_publish_private_pdf_in_renstra_then_withdraw_it()
    {
        Storage::fake('local');
        $renstra = $this->page('Renstra');
        $dipa = $this->page('DIPA');
        $admin = $this->user();
        $index = route('admin.transparency-documents.index');
        $pdf = UploadedFile::fake()->create('renstra.pdf', 50, 'application/pdf');

        $this->actingAs($admin)->get(route('admin.transparency-documents.create'))
            ->assertOk()->assertSee('Renstra')->assertSee('DIPA');
        $this->post(route('admin.transparency-documents.store'), $this->fields($renstra) + ['pdf_file' => $pdf])
            ->assertRedirect($index);

        $document = TransparencyDocument::firstOrFail();
        $pageUrl = route('page.show', $renstra->slug);
        $download = route('transparency-documents.download', $document);
        $this->get($index)->assertOk()->assertSee('Dokumen Uji Renstra')->assertSee('Draf');
        Storage::disk('local')->assertExists($document->pdf_path);
        $this->assertNull($document->published_at);
        $this->get(route('admin.transparency-documents.download', $document))->assertOk();
        $this->get(route('admin.transparency-documents.edit', $document))->assertOk();
        $this->get($pageUrl)->assertOk()->assertDontSee('Dokumen Uji Renstra');
        $this->get($download)->assertNotFound();

        $this->from($index)->post(route('admin.transparency-documents.publish', $document))
            ->assertRedirect($index);
        $this->assertNotNull($document->fresh()->published_at);
        Auth::logout();
        $this->get($pageUrl)->assertOk()->assertSee('Dokumen Uji Renstra')->assertSee('2025-2029');
        $this->get(route('page.show', $dipa->slug))->assertOk()->assertDontSee('Dokumen Uji Renstra');
        Storage::disk('local')->put($document->pdf_path, '%PDF-1.4 test');
        $this->get($download)->assertOk()->assertHeader('Content-Type', 'application/pdf')
            ->assertHeader('Content-Disposition', 'inline; filename=dokumen-uji-renstra.pdf');
        $this->get($download . '?unduh=1')->assertDownload('dokumen-uji-renstra.pdf');
        $this->get($download, ['Range' => 'bytes=0-4'])->assertStatus(206)
            ->assertHeader('Content-Range', 'bytes 0-4/13');
        $this->get(route('admin.transparency-documents.download', $document))->assertRedirect(route('login'));

        $this->actingAs($admin)->from($index)->post(route('admin.transparency-documents.unpublish', $document))
            ->assertRedirect($index);
        $this->get($download)->assertNotFound();
        $this->get($pageUrl)->assertDontSee('Dokumen Uji Renstra');
        Storage::disk('local')->assertExists($document->pdf_path);
    }

    public function test_missing_pdf_cannot_be_published_and_replacement_is_saved_as_draft()
    {
        Storage::fake('local');
        $page = $this->page('Renstra');
        $fields = $this->fields($page);
        $document = TransparencyDocument::create($fields + ['pdf_path' => 'transparency-documents/missing.pdf']);
        $index = route('admin.transparency-documents.index');
        $this->actingAs($this->user())->from($index)
            ->post(route('admin.transparency-documents.publish', $document))->assertSessionHas('error');
        $this->assertNull($document->fresh()->published_at);

        $this->put(route('admin.transparency-documents.update', $document), $fields + [
            'pdf_file' => UploadedFile::fake()->create('baru.pdf', 1, 'application/pdf'),
        ])->assertRedirect($index);
        $document->refresh();
        Storage::disk('local')->assertExists($document->pdf_path);
        $this->from($index)->post(route('admin.transparency-documents.publish', $document))
            ->assertSessionHas('success');
        $this->assertNotNull($document->fresh()->published_at);

        $this->put(route('admin.transparency-documents.update', $document), $fields + [
            'external_url' => 'https://example.test/revisi.pdf',
        ])->assertRedirect($index);
        Storage::disk('local')->assertMissing($document->pdf_path);
        $this->assertNull($document->fresh()->published_at);
    }

    public function test_dipa_external_link_is_only_listed_after_publication_and_edit_goes_back_to_draft()
    {
        $dipa = $this->page('DIPA');
        $index = route('admin.transparency-documents.index');
        $pageUrl = route('page.show', $dipa->slug);
        $pdfUrl = 'https://example.test/dipa.pdf';
        $fields = array_replace($this->fields($dipa), [
            'title' => 'Dokumen Uji DIPA', 'period' => 'Semester I 2026', 'budget_code' => 'DIPA 01',
        ]);

        $this->actingAs($this->user())->post(route('admin.transparency-documents.store'), $fields + ['external_url' => $pdfUrl])
            ->assertRedirect($index);

        $document = TransparencyDocument::firstOrFail();
        $this->get($pageUrl)->assertDontSee($pdfUrl);
        $this->from($index)->post(route('admin.transparency-documents.publish', $document))->assertRedirect($index);
        $this->get($pageUrl)->assertSee($pdfUrl)->assertSee('DIPA 01')->assertSee('Semester I 2026');
        $this->get(route('transparency-documents.download', $document))->assertNotFound();

        $this->put(route('admin.transparency-documents.update', $document), $fields)->assertRedirect($index);
        $this->assertSame($pdfUrl, $document->fresh()->external_url);
        $this->assertNull($document->fresh()->published_at);
        $this->get($pageUrl)->assertDontSee($pdfUrl);
    }

    public function test_documents_require_one_valid_source_and_a_transparency_page()
    {
        $renstra = $this->page('Renstra');
        $other = $this->page('Profil', 'tentang-pengadilan');
        $source = 'https://example.test/dokumen.pdf';
        $store = route('admin.transparency-documents.store');
        $this->actingAs($this->user());

        $this->post($store, $this->fields($renstra))->assertSessionHasErrors('pdf_file');
        $this->post($store, $this->fields($renstra) + ['external_url' => 'http://example.test/dokumen.pdf'])
            ->assertSessionHasErrors('external_url');
        $this->post($store, $this->fields($other) + ['external_url' => $source])
            ->assertSessionHasErrors('page_id');
        $this->post($store, $this->fields($renstra) + ['pdf_file' => UploadedFile::fake()->create('contoh.txt', 1, 'text/plain')])
            ->assertSessionHasErrors('pdf_file');
        $this->post($store, $this->fields($renstra) + [
            'pdf_file' => UploadedFile::fake()->create('contoh.pdf', 1, 'application/pdf'),
            'external_url' => $source,
        ])->assertSessionHasErrors('pdf_file');
        $this->assertSame(0, TransparencyDocument::count());
    }

    public function test_public_reader_filters_by_year_and_month_and_preserves_document_versions(): void
    {
        $page = $this->page('PNBP');
        $create = function ($title, $year, $period, $published = true) use ($page) {
            $document = TransparencyDocument::create(array_replace($this->fields($page), [
                'title' => $title, 'year' => $year, 'period' => $period,
                'pdf_path' => 'transparency-documents/' . $title . '.pdf',
            ]));
            $document->forceFill(['published_at' => $published ? now() : null])->save();

            return $document;
        };
        $january = $create('PNBP Januari', 2026, 'Januari 2026');
        $february = $create('PNBP Februari', 2026, '2026-02');
        $revision = $create('PNBP Februari Revisi', 2026, 'Februari 2026');
        $annual = $create('Laporan Tahun 2025', 2025, 'Semester II Desember 2025');
        $draft = $create('Draf laporan rahasia', 2026, 'Maret', false);
        $route = fn (array $params = []) => route('page.show', ['slug' => $page->slug] + $params);
        $preview = fn (TransparencyDocument $document) => 'data-report-preview="' . route('transparency-documents.download', $document) . '#pagemode=none&amp;view=FitH"';

        $this->get($route())->assertOk()->assertSee('name="bulan"', false)->assertSee($preview($revision), false)
            ->assertSee($preview($january), false)->assertSee('Dokumen pada periode ini')->assertDontSee($preview($draft), false)
            ->assertSee('<iframe class="transparency-pdf" title="Pratinjau dokumen" referrerpolicy="no-referrer" hidden>', false)
            ->assertDontSee('<dialog open', false);
        $this->get($route(['tahun' => 2026, 'bulan' => 1, 'dokumen' => $february->id]))
            ->assertOk()->assertSee($preview($january), false)->assertDontSee($preview($february), false);
        $this->get($route(['tahun' => 2026, 'bulan' => 2, 'dokumen' => $february->id]))
            ->assertOk()->assertSee($preview($february), false)->assertSee($revision->title);
        $this->get($route(['tahun' => 2025, 'bulan' => 0]))
            ->assertOk()->assertSee($preview($annual), false);
        $this->get($route(['tahun' => 2026, 'bulan' => 3]))
            ->assertOk()->assertSee('Belum ada laporan untuk periode yang dipilih.')->assertDontSee('class="transparency-pdf"', false);
    }

    public function test_legacy_wordpress_reports_use_the_reader_without_repeating_the_old_links(): void
    {
        Storage::fake('local');
        $root = Storage::disk('local')->path('');
        config(['wordpress.archive_roots.main' => $root]);
        Storage::disk('local')->put('2026/07/dipa-01.pdf', "%PDF-1.4\n");
        $readerPdf = route('wordpress-uploads.file', '2026/07/dipa-01.pdf', false);
        $uploads = 'https://pta-papuabarat.go.id/wp-content/uploads/';
        $new = $uploads . '2026/07/dipa-01.pdf';
        $other = $uploads . '2026/07/dipa-04.pdf';
        $old = $uploads . '2026/01/dipa-tahun-2025.pdf';
        $page = $this->page('DIPA');
        $page->update(['content' => <<<HTML
            <p>Catatan resmi yang tetap terlihat.</p>
            <h2>Tahun Anggaran 2026 DIPA 01</h2>
            <a href="$new">Buka dokumen</a><a href="$new">DIPA 01</a><a href="$new">Download</a>
            <h2>Tahun Anggaran 2026 DIPA 04</h2><p>$other</p>
            <h2>Tahun Anggaran 2025 DIPA 01</h2><iframe src="$old"></iframe>
            HTML]);
        $route = fn (array $query = []) => route('page.show', ['slug' => $page->slug] + $query);
        $response = $this->get($route())->assertOk()->assertSee('name="tahun"', false)
            ->assertSee('data-report-preview="' . $readerPdf . '#pagemode=none&amp;view=FitH"', false)
            ->assertSeeText('Tahun Anggaran 2026 DIPA 04')->assertDontSee('Download')
            ->assertSeeText('Catatan resmi yang tetap terlihat.')->assertDontSee($old);
        $this->assertSame(2, substr_count($response->getContent(), 'data-report-title='));
        $this->get($readerPdf)->assertOk()->assertHeader('Content-Type', 'application/pdf');
        $this->get($route(['tahun' => 2025]))->assertOk()->assertSee('data-report-preview="' . $old, false)->assertDontSee($other);

        $stored = TransparencyDocument::create(array_replace($this->fields($page), ['year' => 2026, 'source' => $new, 'external_url' => $new]));
        $this->assertSame(1, TransparencyDocument::count());
        $this->get($route())->assertOk()->assertSee('data-report-preview="' . $other, false)->assertDontSee($readerPdf);
        $stored->forceFill(['published_at' => now()])->save();
        $response = $this->get($route())->assertOk()->assertSee('data-report-preview="' . $readerPdf, false);
        $this->assertSame(2, substr_count($response->getContent(), 'data-report-title='));
    }

    public function test_legacy_attachment_table_keeps_the_reporting_month_and_other_sources(): void
    {
        $page = $this->page('Realisasi Anggaran');
        $pdf = 'https://pta-papuabarat.go.id/wp-content/uploads/2026/01/realisasi.pdf';
        $page->update(['content' => <<<HTML
            <h4>Tahun Anggaran 2025 DIPA 01</h4>
            <figure><table><tr><td>Periode</td><td>Lampiran</td></tr>
            <tr><td>Desember 2025</td><td><a href="$pdf">Lihat</a></td></tr></table></figure>
            <p><a href="https://example.test/berkas">Catatan sumber</a></p>
            HTML]);

        $this->get(route('page.show', ['slug' => $page->slug, 'tahun' => 2025, 'bulan' => 12]))
            ->assertOk()->assertSee('name="bulan"', false)->assertSee('data-report-preview="' . $pdf, false)
            ->assertSeeText('Catatan sumber')->assertDontSee('<table>', false);
    }

    public function test_drive_previews_use_the_year_written_next_to_each_legacy_link(): void
    {
        $page = $this->page('Neraca');
        $page->update(['content' => <<<'HTML'
            <h2>2026</h2><h4>DIPA 01</h4>
            <div><iframe src="https://drive.google.com/embeddedfolderview?id=neraca_26#grid"></iframe></div>
            <p><strong>Tahun 2025</strong>: <a href="https://drive.google.com/open?id=neraca_25&amp;resourcekey=0-demo">Buka dokumen</a><br>
                <strong>Tahun 2024</strong>: <a href="https://drive.google.com/uc?export=download&amp;id=neraca_24">Lihat</a></p>
            <h2>Arsip</h2><p>https://drive.google.com/file/d/neraca_lama/view</p>
            <p><a href="https://drive.google.com.example.test/open?id=other">Catatan eksternal</a></p>
            HTML]);
        $stored = TransparencyDocument::create(array_replace($this->fields($page), [
            'title' => 'Neraca 2025 terdaftar', 'source' => 'Keuangan', 'external_url' => 'https://drive.google.com/file/d/neraca_25/view',
        ]));
        $stored->forceFill(['published_at' => now()])->save();
        $route = fn (array $query = []) => route('page.show', ['slug' => $page->slug] + $query);

        $this->get($route())->assertOk()->assertSee('data-report-preview="https://drive.google.com/embeddedfolderview?id=neraca_26#list"', false)
            ->assertSee('data-report-source-label="Buka folder di Google Drive"', false)->assertSeeText('Tanpa tahun')
            ->assertDontSee('src="https://drive.google.com.example.test/', false);
        $this->get($route(['tahun' => 2025]))->assertOk()->assertSeeText($stored->title)
            ->assertSee('data-report-preview="https://drive.google.com/file/d/neraca_25/preview?resourcekey=0-demo"', false)
            ->assertSeeText('1 berkas');
        $this->get($route(['tahun' => 2024]))->assertOk()->assertSee('data-report-preview="https://drive.google.com/file/d/neraca_24/preview"', false);
        $this->get($route(['tahun' => 0]))->assertOk()->assertSee('data-report-preview="https://drive.google.com/file/d/neraca_lama/preview"', false);
        $this->assertSame('https://drive.google.com/file/d/neraca_25/view', $stored->fresh()->external_url);
    }

    public function test_reports_show_drive_files_from_html_iframes_and_registered_urls(): void
    {
        $page = $this->page('Laporan Penggunaan Biaya Perkara', 'informasi-hukum');
        $page->update(['slug' => 'laporan-penggunaan-biaya-perkara', 'content' => <<<'HTML'
            <h3>Tahun 2026</h3><div><iframe src="https://drive.google.com/file/d/laporan_26/preview?usp=embed" width="700"></iframe></div>
            <h3>Tahun 2025</h3><pre><code>&lt;div&gt;&lt;iframe src="https://drive.google.com/file/d/laporan_25/preview"&gt;&lt;/iframe&gt;&lt;/div&gt;</code></pre>
            <h3>Tahun 2024</h3><iframe srcdoc='&lt;iframe src="https://drive.google.com/file/d/laporan_24/preview"&gt;&lt;/iframe&gt;'></iframe>
            HTML]);
        $route = fn (int $year) => route('page.show', ['slug' => $page->slug, 'tahun' => $year]);
        foreach ([2026, 2025, 2024] as $year) {
            $preview = 'https://drive.google.com/file/d/laporan_' . ($year % 100) . '/preview';
            $this->get($route($year))->assertOk()->assertSee('data-report-preview="' . $preview . '"', false)
                ->assertDontSee('src="' . $preview, false)->assertDontSee('&lt;iframe', false)->assertDontSee('srcdoc=', false);
        }

        $this->actingAs($this->user())->post(route('admin.transparency-documents.store'), array_replace($this->fields($page), [
            'title' => 'Arsip terdaftar', 'year' => 2025, 'external_url' => 'https://drive.google.com/file/d/laporan_25/view',
        ]))->assertRedirect(route('admin.transparency-documents.index'));
        $stored = TransparencyDocument::firstOrFail();
        $this->from(route('admin.transparency-documents.index'))->post(route('admin.transparency-documents.publish', $stored))
            ->assertSessionHas('success');
        $this->get($route(2025))->assertOk()->assertSeeText('Arsip terdaftar')->assertSeeText('1 berkas');
    }

    public function test_legacy_table_links_open_the_same_popup_and_do_not_expose_other_years(): void
    {
        $page = $this->page('LHKASN');
        $page->update(['content' => <<<'HTML'
            <table>
                <tr><th>Nama</th><th>Tahun</th><th>Dokumen</th></tr>
                <tr><td>Pejabat A</td><td>2026</td><td><a href="https://drive.google.com/file/d/report_26/view">Laporan A</a></td></tr>
                <tr><td>Pejabat B</td><td>2025</td><td><iframe src="https://drive.google.com/file/d/report_25/preview"></iframe></td></tr>
            </table>
            HTML]);

        $this->get(route('page.show', ['slug' => $page->slug, 'tahun' => 2026]))->assertOk()
            ->assertSee('data-report-reference="berkas-', false)
            ->assertSee('data-report-preview="https://drive.google.com/file/d/report_26/preview"', false)
            ->assertDontSee('https://drive.google.com/file/d/report_25/preview');
        $this->get(route('page.show', ['slug' => $page->slug, 'tahun' => 2025]))->assertOk()
            ->assertSee('data-report-preview="https://drive.google.com/file/d/report_25/preview"', false)
            ->assertDontSee('https://drive.google.com/file/d/report_26/view');
    }

    public function test_author_cannot_manage_documents_and_inactive_page_hides_pdf()
    {
        Storage::fake('local');
        $page = $this->page('Renstra');
        $document = TransparencyDocument::create($this->fields($page) + ['pdf_path' => 'transparency-documents/renstra.pdf']);
        Storage::disk('local')->put($document->pdf_path, '%PDF-1.4');
        $this->actingAs($this->user(User::ROLE_AUTHOR_SATKER));
        $this->get(route('admin.transparency-documents.index'))->assertRedirect(route('admin.dashboard'));
        $this->post(route('admin.transparency-documents.publish', $document))->assertRedirect(route('admin.dashboard'));
        $this->get(route('admin.transparency-documents.download', $document))->assertRedirect(route('admin.dashboard'));

        $document->published_at = now();
        $document->save();
        $page->update(['is_active' => false]);
        $this->get(route('transparency-documents.download', $document))->assertNotFound();

        $page->delete();
        $this->assertNull($document->fresh()->page_id);
        Storage::disk('local')->assertExists($document->pdf_path);
    }

    private function user($role = User::ROLE_ADMIN)
    {
        return User::create([
            'name' => 'Penguji Dokumen',
            'email' => $role . '@example.test',
            'password' => bcrypt('testing-password'),
            'role' => $role,
        ]);
    }

    private function page($title, $menuGroup = TransparencyDocument::PAGE_GROUP)
    {
        return Page::create([
            'title' => $title,
            'slug' => strtolower($title),
            'content' => '<p>Informasi resmi.</p>',
            'menu_group' => $menuGroup,
            'is_active' => true,
        ]);
    }

    private function fields(Page $page)
    {
        return [
            'page_id' => $page->id,
            'title' => 'Dokumen Uji Renstra',
            'year' => 2025,
            'period' => '2025-2029',
            'version' => 'Reviu',
            'source' => 'Bagian Perencanaan',
        ];
    }
}

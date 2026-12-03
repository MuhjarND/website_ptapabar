<?php

namespace Tests\Feature;

use App\Page;
use Tests\MigratesTestDatabase;
use Tests\TestCase;

class WordPressPageImportTest extends TestCase
{
    use MigratesTestDatabase;

    public function test_fills_only_existing_empty_static_menu_pages_from_safe_public_content(): void
    {
        $parent = $this->page('sejarah', ['content' => '<p>Sejarah Laravel</p>']);
        $placeholder = '<p>Konten halaman ini sedang dalam proses pembaruan. Silakan hubungi admin untuk informasi lebih lanjut.</p>';
        $vision = $this->page('visi-dan-misi', ['content' => $placeholder, 'parent_id' => $parent->id, 'order' => 5]);
        $report = $this->page('laporan-lhkpn-dan-lhkasn');
        $missing = ['jadwal-sidang', 'draf', 'terlindung', 'pengawasan', 'laporan-akses-informasi', 'nonaktif'];
        foreach ($missing as $slug) {
            $this->page($slug, ['is_active' => $slug !== 'nonaktif']);
        }
        $arguments = ['dump' => base_path('tests/Fixtures/wordpress-pages.sql')];

        $this->artisan('wordpress:import-pages', $arguments)
            ->expectsOutput('Pratinjau: 2 halaman siap diisi. Tidak ada perubahan.')->assertSuccessful();
        $this->assertSame($placeholder, $vision->refresh()->content);
        $this->artisan('wordpress:import-pages', $arguments + ['--apply' => true, '--expect-database' => 'produksi'])
            ->assertFailed();
        $this->assertNull($report->refresh()->content);

        $apply = $arguments + ['--apply' => true, '--expect-database' => ':memory:'];
        $this->artisan('wordpress:import-pages', $apply)
            ->expectsOutput('2 halaman diisi. Struktur menu tidak berubah.')->assertSuccessful();
        $this->assertSame($parent->id, $vision->refresh()->parent_id);
        $this->assertEquals(5, $vision->order);
        $this->assertSame('tentang-pengadilan', $vision->menu_group);
        $this->assertSame('<p>Sejarah Laravel</p>', $parent->refresh()->content);
        $this->assertStringContainsString('Ikhtisar LHKASN', $report->refresh()->content);
        $this->assertStringContainsString('https://drive.google.com/drive/folders/Contoh_123', $report->content);
        $this->assertStringContainsString('/wp-content/uploads/2026/01/ikhtisar.pdf', $report->content);
        $this->assertStringNotContainsString('<iframe', $report->content);
        $this->assertSame(0, Page::whereIn('slug', $missing)->whereNotNull('content')->count());
        $this->assertDatabaseMissing('pages', ['slug' => 'hanya-di-wordpress']);
        $this->get(route('page.show', $vision->slug))->assertOk()
            ->assertSeeText('Misi dari WordPress')->assertSeeText('Buka dokumen')
            ->assertSee('/wp-content/uploads/2026/01/renstra.pdf', false)
            ->assertSee('href="/halaman/laporan-lhkpn-dan-lhkasn"', false)->assertDontSee('alert(1)', false);
        $this->artisan('wordpress:import-pages', $apply)
            ->expectsOutput('0 halaman diisi. Struktur menu tidak berubah.')->assertSuccessful();
    }

    private function page(string $slug, array $attributes = []): Page
    {
        return Page::create($attributes + ['title' => ucfirst(str_replace('-', ' ', $slug)), 'slug' => $slug,
            'menu_group' => 'tentang-pengadilan', 'is_active' => true]);
    }
}

<?php

namespace Tests\Feature;

use App\Post;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Http;
use Tests\MigratesTestDatabase;
use Tests\TestCase;

class PapedaAnnouncementsTest extends TestCase
{
    use MigratesTestDatabase;

    public function test_immediate_delivery_validates_publishes_and_withdraws_without_scheduler(): void
    {
        config([
            'services.papeda.announcement_push_token' => 'write-only',
            'services.papeda.announcement_token' => 'read-only',
            'services.papeda.announcement_url' => 'https://papeda.example.test/api/pengumuman-pta',
        ]);
        $url = route('papeda.announcements.receive');
        $headers = ['X-Papeda-Announcement-Token' => 'write-only'];
        $payload = ['id' => 32, 'announcement' => [
            'title' => 'Pengumuman dari PAPEDA', 'sender_type' => 'non_mahkamah_agung',
            'published_at' => '2026-12-04T10:00:00+09:00',
        ]];
        $this->putJson($url, $payload)->assertUnauthorized();
        $this->putJson($url, $payload, ['X-Papeda-Announcement-Token' => 'read-only'])->assertUnauthorized();
        $this->putJson($url, ['id' => 32], $headers)->assertUnprocessable()->assertJsonValidationErrors('announcement');
        $this->putJson($url, ['id' => 32, 'announcement' => $payload['announcement'] + ['file_path' => 'internal.pdf']], $headers)
            ->assertUnprocessable()->assertJsonValidationErrors('announcement');

        $this->putJson($url, $payload, $headers)->assertOk()->assertExactJson(['synced' => true]);
        $detail = route('pengumuman.detail', 'pengumuman-papeda-32');
        $this->get($detail)->assertOk()->assertSee('Pengumuman dari PAPEDA')->assertDontSee('Unduh PDF');

        $payload['announcement']['title'] = 'Pengumuman diperbarui';
        $this->putJson($url, $payload, $headers)->assertOk();
        $this->assertSame(1, Post::where('papeda_letter_id', 32)->count());
        $this->get($detail)->assertOk()->assertSee('Pengumuman diperbarui');
        $outgoing = ['id' => 32, 'announcement' => [
            'title' => 'Pengumuman surat keluar', 'sender_type' => 'pta_papua_barat',
            'published_at' => $payload['announcement']['published_at'], 'has_pdf' => true,
        ]];
        $outgoingDetail = route('pengumuman.detail', 'pengumuman-papeda-surat-keluar-32');
        $outgoingUrl = route('papeda.announcements.receive-outgoing');
        $this->putJson($outgoingUrl, $outgoing, $headers)->assertOk();
        $pdfUrl = 'https://papeda.example.test/api/pengumuman-pta/surat-keluar/32/pdf';
        $this->get($outgoingDetail)->assertOk()->assertSee('Pengumuman surat keluar')->assertSee('Sumber: PAPEDA')
            ->assertSee('src="' . $pdfUrl . '"', false)->assertSee('href="' . $pdfUrl . '?download=1"', false);
        $this->assertDatabaseHas('posts', ['papeda_outgoing_letter_id' => 32, 'announcement_category' => 'pta-papua-barat']);
        $this->putJson($outgoingUrl, array_replace($outgoing, ['announcement' => null]), $headers)->assertOk();
        $this->get($outgoingDetail)->assertNotFound();
        $this->get($detail)->assertOk();
        $this->putJson($url, ['id' => 32, 'announcement' => null], $headers)->assertOk();
        $this->get($detail)->assertNotFound();
    }

    public function test_sync_publishes_updates_and_withdraws_only_papeda_announcements(): void
    {
        $url = 'https://papeda.example.test/api/pengumuman-pta';
        config(['services.papeda.announcement_url' => $url, 'services.papeda.announcement_token' => 'test-only']);
        $feed = [
            ['id' => 11, 'title' => 'Pengumuman MA', 'sender_type' => 'mahkamah_agung'],
            ['id' => 12, 'title' => 'Pengumuman Badilag', 'sender_type' => 'badilag'],
            ['id' => 13, 'title' => 'Pengumuman eksternal <script>', 'sender_type' => 'non_mahkamah_agung'],
            ['id' => 12, 'source' => 'outgoing', 'title' => 'Pengumuman PTA dari surat keluar', 'sender_type' => 'pta_papua_barat', 'has_pdf' => true],
        ];
        $feed = array_map(fn ($item) => $item + ['published_at' => '2026-12-04T10:00:00+09:00'], $feed);

        Post::create([
            'title' => 'Pengumuman manual', 'slug' => 'pengumuman-manual', 'category' => 'pengumuman',
            'workflow_status' => Post::STATUS_PUBLISHED, 'is_published' => true,
        ]);

        Http::preventStrayRequests();
        $status = 200;
        Http::fake([$url => function () use (&$feed, &$status) {
            return Http::response(['announcements' => $feed], $status);
        }]);
        $this->artisan('papeda:sync-announcements')->assertSuccessful();
        $this->artisan('papeda:sync-announcements')->assertSuccessful();
        Http::assertSent(fn (Request $request) => $request->url() === $url
            && $request->hasHeader('X-Papeda-Announcement-Token', 'test-only'));
        $this->assertSame(3, Post::whereNotNull('papeda_letter_id')->count());
        $outgoingDetail = route('pengumuman.detail', 'pengumuman-papeda-surat-keluar-12');
        $this->get($outgoingDetail)->assertOk()->assertSee('Pengumuman PTA dari surat keluar')->assertSee('Unduh PDF');
        foreach ([11 => 'mahkamah-agung', 12 => 'badilag', 13 => 'lain-lain'] as $id => $category) {
            $this->assertDatabaseHas('posts', [
                'papeda_letter_id' => $id, 'category' => 'pengumuman', 'announcement_category' => $category,
            ]);
        }

        $this->get(route('home'))->assertOk()->assertSee('Pengumuman Badilag');
        $this->get(route('pengumuman.index', ['announcement_category' => 'lain-lain']))
            ->assertOk()->assertSee('Pengumuman eksternal')->assertDontSee('Pengumuman Badilag');
        $detail = route('pengumuman.detail', 'pengumuman-papeda-13');
        $this->get($detail)->assertOk()->assertSee('Sumber: PAPEDA')->assertDontSee('Pengumuman eksternal <script>', false);

        $feed = [];
        $status = 503;
        $this->artisan('papeda:sync-announcements')->assertFailed();
        $this->get($detail)->assertOk();

        $status = 200;
        $feed = [['id' => 12, 'title' => 'Badilag diperbarui', 'sender_type' => 'badilag', 'published_at' => '2026-12-04T10:00:00+09:00']];
        $this->artisan('papeda:sync-announcements')->assertSuccessful();
        $this->get($outgoingDetail)->assertNotFound();
        $this->get($detail)->assertNotFound();
        $this->get(route('pengumuman.index'))->assertOk()->assertSee('Badilag diperbarui')->assertSee('Pengumuman manual')
            ->assertDontSee('Pengumuman eksternal');
        $this->assertDatabaseHas('posts', ['papeda_letter_id' => 12, 'slug' => 'pengumuman-papeda-12', 'title' => 'Badilag diperbarui']);
    }
}

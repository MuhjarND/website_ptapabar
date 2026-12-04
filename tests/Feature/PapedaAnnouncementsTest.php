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
        $this->get($detail)->assertOk()->assertSee('Pengumuman dari PAPEDA');

        $payload['announcement']['title'] = 'Pengumuman diperbarui';
        $this->putJson($url, $payload, $headers)->assertOk();
        $this->assertSame(1, Post::where('papeda_letter_id', 32)->count());
        $this->get($detail)->assertOk()->assertSee('Pengumuman diperbarui');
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
        $this->get($detail)->assertNotFound();
        $this->get(route('pengumuman.index'))->assertOk()->assertSee('Badilag diperbarui')->assertSee('Pengumuman manual')
            ->assertDontSee('Pengumuman eksternal');
        $this->assertDatabaseHas('posts', ['papeda_letter_id' => 12, 'slug' => 'pengumuman-papeda-12', 'title' => 'Badilag diperbarui']);
    }
}

<?php

namespace Tests\Feature;

use App\Post;
use App\PostCategory;
use Tests\MigratesTestDatabase;
use Tests\TestCase;

class ImportNewsBackupTest extends TestCase
{
    use MigratesTestDatabase;

    public function test_only_missing_published_news_and_documentation_are_imported_without_running_the_dump(): void
    {
        $existing = Post::create(['title' => 'Berita Ada', 'slug' => 'berita-ada', 'content' => 'Teks yang diedit', 'category' => 'berita']);
        $existing->forceFill(['wordpress_id' => 12])->save();
        Post::create(['title' => 'Berita Berbeda', 'slug' => 'slug-bentrok', 'category' => 'berita']);

        $dump = tempnam(sys_get_temp_dir(), 'pta-news-');
        file_put_contents($dump, <<<'SQL'
            CREATE TABLE `posts` (`id` BIGINT);
            INSERT INTO `users` (`id`, `name`) VALUES (996, 'Akun cadangan');
            INSERT INTO `post_categories` (`id`, `slug`) VALUES (900, 'rapat');
            INSERT INTO `posts` (`id`, `title`, `slug`, `content`, `category`, `post_category_id`, `is_published`, `workflow_status`, `created_at`, `updated_at`, `wordpress_id`, `wordpress_cover_path`) VALUES
            (1, 'Berita Baru', 'berita-baru', '<p>Isi berita</p><script>ignored</script>', 'berita', 900, 1, 'published', '2026-11-16 02:49:57', '2026-11-16 02:49:57', 11, '2026/11/foto.jpg'),
            (2, 'Berita Lama dari Arsip', 'slug-arsip', '<p>Jangan ditimpa</p>', 'berita', 900, 1, 'published', '2026-11-15 13:00:00', '2026-11-15 13:00:00', 12, NULL),
            (3, 'Pengumuman Cadangan', 'pengumuman-cadangan', '<p>Pengumuman</p>', 'pengumuman', NULL, 1, 'published', '2026-11-15 13:00:00', '2026-11-15 13:00:00', 13, NULL),
            (4, 'Berita Draf', 'berita-draf', '<p>Draf</p>', 'berita', NULL, 0, 'draft', '2026-11-15 13:00:00', '2026-11-15 13:00:00', 14, NULL),
            (5, 'Konflik', 'slug-bentrok', '<p>Konten lain</p>', 'berita', NULL, 1, 'published', '2026-11-15 13:00:00', '2026-11-15 13:00:00', NULL, NULL);
            INSERT INTO `post_photos` (`id`, `post_id`, `image`, `caption`, `order`, `wordpress_path`) VALUES
            (101, 1, '', 'Laporan', 1, '2026/11/laporan.pdf'),
            (102, 2, '', 'Foto susulan', 2, '2026/11/foto-2.jpg');
            SQL);

        try {
            $this->artisan('news:import-backup', ['dump' => $dump])->assertSuccessful();
            $this->assertDatabaseMissing('posts', ['slug' => 'berita-baru']);
            $options = ['dump' => $dump, '--apply' => true];
            $this->artisan('news:import-backup', $options + ['--expect-database' => 'wrong'])->assertFailed();
            $this->assertDatabaseMissing('posts', ['slug' => 'berita-baru']);
            for ($i = 0; $i < 2; $i++) {
                $this->artisan('news:import-backup', $options + ['--expect-database' => ':memory:'])->assertSuccessful();
            }
            $post = Post::where('slug', 'berita-baru')->firstOrFail();
            $this->assertSame('<p>Isi berita</p>', $post->content);
            $this->assertSame('2026-11-16 02:49:57', $post->published_at->format('Y-m-d H:i:s'));
            $this->assertEquals(PostCategory::where('slug', 'rapat')->value('id'), $post->post_category_id);
            $this->assertSame('2026/11/foto.jpg', $post->wordpress_cover_path);
            $this->assertSame(['2026/11/laporan.pdf'], $post->photos()->pluck('wordpress_path')->all());
            $this->assertSame(['2026/11/foto-2.jpg'], $existing->photos()->pluck('wordpress_path')->all());
            $this->assertSame('Teks yang diedit', $existing->fresh()->content);
            $this->assertDatabaseCount('posts', 3);
            $this->assertDatabaseMissing('users', ['id' => 996]);
        } finally {
            unlink($dump);
        }
    }
}

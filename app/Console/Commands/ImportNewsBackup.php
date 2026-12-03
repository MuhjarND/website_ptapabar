<?php

namespace App\Console\Commands;

use App\Post;
use App\PostCategory;
use App\Support\WordPressContent;
use App\Support\WordPressDump;
use Illuminate\Console\Command;
use Illuminate\Database\QueryException;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use RuntimeException;

class ImportNewsBackup extends Command
{
    protected $signature = 'news:import-backup {dump : Dump SQL Laravel dari phpMyAdmin}
                            {--apply : Simpan berita dan dokumentasi yang belum ada}
                            {--expect-database= : Nama database tujuan yang tepat untuk --apply}';
    protected $description = 'Gabungkan berita terbit dan rujukan dokumentasi dari cadangan Laravel';

    public function handle(): int
    {
        $file = $this->argument('dump');
        $apply = $this->option('apply');
        $database = DB::connection()->getDatabaseName();
        if (!is_file($file) || !is_readable($file)) {
            $this->error('File dump tidak dapat dibaca.');
            return self::FAILURE;
        }
        if ($apply && $database !== $this->option('expect-database')) {
            $this->error('Nama database tujuan tidak cocok dengan --expect-database.');
            return self::FAILURE;
        }

        try {
            $source = $this->readSource($file);
            $run = fn () => $this->merge($source, $apply);
            $counts = $apply ? DB::transaction($run) : $run();
        } catch (QueryException) {
            $this->error('Database tujuan tidak dapat dibaca atau ditulis. Periksa koneksi, izin, dan skema.');
            return self::FAILURE;
        } catch (RuntimeException $e) {
            $this->error($e->getMessage());
            return self::FAILURE;
        }

        $this->info(($apply ? 'Impor selesai: ' : 'Pratinjau, tanpa perubahan database: ') . $database);
        $this->table(array_keys($counts), [array_values($counts)]);

        return self::SUCCESS;
    }

    private function readSource(string $file): array
    {
        $posts = $photos = $categories = [];
        foreach ((new WordPressDump($file, ''))->rows(['posts'], ['post_photos', 'post_categories']) as [$table, $row]) {
            if ($table === 'posts') {
                if (!array_key_exists('category', $row) || !array_key_exists('is_published', $row)) {
                    throw new RuntimeException('Dump tidak memiliki format tabel berita Laravel.');
                }
                if ($row['category'] === 'berita' && $row['is_published'] === '1'
                    && ($row['workflow_status'] ?? Post::STATUS_PUBLISHED) === Post::STATUS_PUBLISHED) {
                    $posts[$row['id']] = $row;
                }
            } elseif ($table === 'post_photos') {
                $photos[$row['post_id']][] = $row;
            } else {
                $categories[$row['id']] = $row['slug'];
            }
        }

        return [$posts, $photos, $categories];
    }

    private function merge(array $source, bool $apply): array
    {
        [$posts, $photos, $categories] = $source;
        $targetCategories = PostCategory::pluck('id', 'slug');
        $counts = ['Berita baru' => 0, 'Sudah ada' => 0, 'Konflik slug' => 0, 'Dokumentasi baru' => 0];

        foreach ($posts as $id => $row) {
            $wordpressId = (int) ($row['wordpress_id'] ?? 0) ?: null;
            $slug = Str::limit(Str::slug($row['slug'] ?? $row['title']), 255, '') ?: 'berita-arsip-' . $id;
            $existing = $wordpressId ? Post::where('wordpress_id', $wordpressId)->first() : null;
            if (!$existing) {
                $existing = Post::where('slug', $slug)->first();
                if ($existing && ($existing->title !== $row['title'] || $existing->category !== 'berita'
                    || ($wordpressId && $existing->wordpress_id && (int) $existing->wordpress_id !== $wordpressId))) {
                    $counts['Konflik slug']++;
                    $this->warn('Slug tidak dimasukkan: ' . $slug);
                    continue;
                }
            }
            if ($existing && ($existing->category !== 'berita' || !$existing->is_published
                || ($existing->workflow_status && $existing->workflow_status !== Post::STATUS_PUBLISHED))) {
                $counts['Sudah ada']++;
                continue;
            }

            $counts[$existing ? 'Sudah ada' : 'Berita baru']++;
            $post = $existing ?? new Post;
            if (!$existing && $apply) {
                [$html, $cover] = WordPressContent::clean($row['content'] ?? '');
                $category = $categories[$row['post_category_id'] ?? ''] ?? '';
                $post->forceFill([
                    'title' => Str::limit($row['title'], 255, ''),
                    'slug' => $slug,
                    'content' => $html,
                    'excerpt' => Post::sanitizeExcerpt(($row['excerpt'] ?? '') ?: $html, 200),
                    'image' => $this->localFile($row['image'] ?? '', 'posts', 'jpe?g|png|gif|webp|avif'),
                    'category' => 'berita',
                    'post_category_id' => $targetCategories[$category] ?? null,
                    'news_scope' => ($row['news_scope'] ?? null) === Post::NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT
                        ? $row['news_scope'] : Post::NEWS_SCOPE_TERKINI,
                    'is_published' => true,
                    'workflow_status' => Post::STATUS_PUBLISHED,
                    'published_at' => $row['published_at'] ?? $row['created_at'],
                    'created_at' => $row['created_at'],
                    'updated_at' => $row['updated_at'],
                    'wordpress_id' => $wordpressId,
                    'wordpress_cover_path' => WordPressContent::imagePath($row['wordpress_cover_path'] ?? '') ?? $cover,
                ])->save();
            }

            $known = $existing ? $existing->photos()->get()->mapWithKeys(fn ($photo) => [
                ($photo->wordpress_path ?: $photo->image) => true,
            ])->all() : [];
            foreach ($photos[$id] ?? [] as $photo) {
                $wordpressPath = WordPressContent::filePath($photo['wordpress_path'] ?? '');
                $image = $this->localFile($photo['image'] ?? '', 'post-photos', 'jpe?g|png|gif|webp|avif|pdf');
                $key = $wordpressPath ?: $image;
                if (!$key || isset($known[$key])) {
                    continue;
                }
                $known[$key] = true;
                $counts['Dokumentasi baru']++;
                if ($apply) {
                    $post->photos()->create([
                        'wordpress_path' => $wordpressPath,
                        'image' => $image ?? '',
                        'caption' => isset($photo['caption']) ? Str::limit($photo['caption'], 255, '') : null,
                        'order' => (int) ($photo['order'] ?? 0),
                    ]);
                }
            }
        }

        return $counts;
    }

    private function localFile(string $path, string $directory, string $extensions): ?string
    {
        return strlen($path) <= 255 && preg_match('~\A' . $directory . '/[A-Za-z0-9][A-Za-z0-9._-]*\.(?:' . $extensions . ')\z~i', $path)
            ? $path : null;
    }
}

<?php

namespace App\Console\Commands;

use App\Page;
use App\Post;
use App\Support\WordPressContent;
use App\Support\WordPressDump;
use Illuminate\Console\Command;
use Illuminate\Database\QueryException;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use RuntimeException;

class ImportWordPressPages extends Command
{
    protected $signature = 'wordpress:import-pages {dump : Path to the phpMyAdmin SQL export}
        {--slug=* : Only preview or fill these Laravel page slugs}
        {--apply : Fill existing empty pages; the default is preview only}
        {--expect-database= : Exact Laravel database name required with --apply}';

    protected $description = 'Isi halaman menu Laravel yang kosong dari arsip halaman publik WordPress';

    private const ALIASES = [
        'laporan-lhkpn-dan-lhkasn' => 'laporan-lhkasn',
        'petugas-informasi-pelayanan-terpadu-satu-pintu' => 'petugas-informasi-pelayanan-terpadu-satu-pintu-dan-pengaduan',
        'kode-etik-hakim-kebijakan' => 'kode-etik-hakim',
        'pedoman-pengawasan-kebijakan' => 'pedoman-pengawasan',
        'daftar-nama-pejabat-pengawas-kebijakan' => 'nama-nama-pejabat-pengawas',
        'pedoman-pengelolaan-kepaniteraan-kebijakan' => 'pedoman-pengelolaan-kepaniteraan',
        'pedoman-pengelolaan-kesekretariatan-kebijakan' => 'pedoman-pengelolaan-kesekretariatan',
        'radius-biaya-panggilan-hukum' => 'radius-biaya-panggilan',
        'putusan-kehormatan-hakim' => 'putusan-majelis-kehormatan-hakim',
        'sakip' => 'sakip-2',
    ];

    private const KEEP_LARAVEL = [
        'home', 'alamat-dan-kontak', 'jadwal-sidang', 'jadwal-pelaksanaan-sidang', 'statistik-perkara', 'direktori-putusan',
        'ecourt', 'e-court', 'form-pengaduan', 'formulir-pengaduan-masyarakat-pelayanan-pta-papua-barat',
        'layanan-publik', 'berita', 'news', 'pengumuman', 'galeri', 'tinta-peradilan', 'agenda-pimpinan', 'hasil-survei-pelayanan',
    ];

    private const REVIEW = [
        'panggilan-ghaib', 'laporan-akses-informasi', 'laporan-rekapitulasi-pengaduan', 'hukuman-disiplin',
        'tingkat-dan-jenis-hukuman-disiplin', 'statistik-hukuman-disiplin',
    ];

    // The legacy site's active header links to this specific SOP page.
    private const PREFERRED_WORDPRESS_IDS = ['standar-operasional-prosedur' => 1520];

    public function handle(): int
    {
        $file = $this->argument('dump');
        $apply = $this->option('apply');
        try {
            if (!is_file($file) || !is_readable($file)) {
                throw new RuntimeException('File dump WordPress tidak dapat dibaca.');
            }
            if ($apply && (!$this->option('expect-database') || $this->option('expect-database') !== DB::connection()->getDatabaseName())) {
                throw new RuntimeException('Nama database tujuan tidak cocok dengan --expect-database. Tidak ada perubahan.');
            }

            $archive = $this->archive($file);
            $run = fn () => $this->fillPages($archive, $apply);
            $rows = $apply ? DB::transaction($run) : $run();
        } catch (QueryException) {
            $this->error('Database Laravel tidak dapat dibaca atau ditulis. Periksa koneksi; tidak ada perubahan dari impor yang gagal.');
            return self::FAILURE;
        } catch (RuntimeException $e) {
            $this->error($e->getMessage());
            return self::FAILURE;
        }

        $this->table(['Slug Laravel', 'Sumber WordPress', 'Hasil'], $rows);
        $changed = count(array_filter($rows, fn ($row) => in_array($row[2], ['Siap diisi', 'Diisi'], true)));
        $this->info($apply ? "$changed halaman diisi. Struktur menu tidak berubah." : "Pratinjau: $changed halaman siap diisi. Tidak ada perubahan.");

        return self::SUCCESS;
    }

    private function archive(string $file): array
    {
        $pages = [];
        $dump = new WordPressDump($file, config('wordpress.dump_prefix', 'wp_'));
        foreach ($dump->rows(['posts']) as [, $row]) {
            if ($row['post_type'] !== 'page' || $row['post_status'] !== 'publish' || ($row['post_password'] ?? '') !== '') {
                continue;
            }
            $slug = Str::slug(rawurldecode($row['post_name']));
            if ($slug !== '') {
                $pages[$slug][] = $row;
            }
        }

        return $pages;
    }

    private function fillPages(array $archive, bool $apply): array
    {
        $pages = Page::where('is_active', true)->whereIn('menu_group', array_keys(Page::menuGroupOptions()))
            ->orderBy('menu_group')->orderBy('order')->orderBy('id')
            ->when($apply, fn ($query) => $query->lockForUpdate())->get();
        $selected = $this->option('slug');
        $targets = $pages->pluck('slug', 'slug')->all();
        foreach (self::ALIASES as $target => $source) {
            if (isset($targets[$target])) {
                $targets[$source] ??= $target;
            }
        }

        $rows = [];
        foreach ($pages as $page) {
            if (!$selected || in_array($page->slug, $selected, true)) {
                $rows[] = $this->fillPage($page, $archive, $targets, $apply);
            }
        }
        foreach (array_diff($selected, $pages->pluck('slug')->all()) as $missing) {
            $rows[] = [$missing, '-', 'Bukan halaman menu aktif'];
        }

        return $rows;
    }

    private function fillPage(Page $page, array $archive, array $targets, bool $apply): array
    {
        $slug = $page->slug;
        $source = isset($archive[$slug]) ? $slug : (self::ALIASES[$slug] ?? $slug);
        if (in_array($slug, self::KEEP_LARAVEL, true)) {
            return [$slug, '-', 'Tetap gunakan Laravel'];
        }
        $existing = strtolower(Post::sanitizeExcerpt($page->content));
        if (!in_array($existing, ['', 'konten halaman ini sedang dalam proses pembaruan. silakan hubungi admin untuk informasi lebih lanjut.'], true)
            || preg_match('/<(?:img|iframe|embed|object|video|a)\b/i', (string) $page->content)) {
            return [$slug, '-', 'Sudah berisi'];
        }
        if (in_array($slug, self::REVIEW, true) || in_array($source, self::REVIEW, true)) {
            return [$slug, $source, 'Perlu peninjauan admin'];
        }

        $candidates = [];
        foreach (array_unique([$source, self::ALIASES[$slug] ?? $source]) as $candidateSlug) {
            foreach ($archive[$candidateSlug] ?? [] as $row) {
                [$html] = WordPressContent::clean($row['post_content'], $targets);
                if ((new Page(['content' => $html]))->hasPublicContent()) {
                    if ((int) $row['ID'] === (self::PREFERRED_WORDPRESS_IDS[$slug] ?? null)) {
                        $candidates = [$html => true];
                        break;
                    }
                    $candidates[$html] = ($candidates[$html] ?? false) || Str::slug($row['post_title']) === Str::slug($page->title);
                }
            }
            if ($candidates) {
                $source = $candidateSlug;
                break;
            }
        }
        if (count($candidates) > 1 && array_filter($candidates)) {
            $candidates = array_filter($candidates);
        }
        if (count($candidates) !== 1) {
            return [$slug, $source, $candidates ? 'Beberapa sumber berbeda; periksa manual' : 'Tidak ada isi publik yang cocok'];
        }

        if ($apply) {
            $page->update(['content' => array_key_first($candidates)]);
        }

        return [$slug, $source, $apply ? 'Diisi' : 'Siap diisi'];
    }
}

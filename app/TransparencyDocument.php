<?php

namespace App;

use App\Support\DriveReportLink;
use App\Support\LegacyPageReports;
use App\Support\WordPressContent;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

class TransparencyDocument extends Model
{
    public const PAGE_GROUP = 'transparansi';
    private const OTHER_REPORT_PAGES = ['laporan-penggunaan-biaya-perkara', 'program-kerja-tahunan'];
    public const STORAGE_DIRECTORY = 'transparency-documents';
    public const MONTHS = [
        1 => 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
        'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember',
    ];

    protected $fillable = [
        'page_id', 'title', 'year', 'period', 'version', 'budget_code',
        'source', 'pdf_path', 'external_url',
    ];

    protected $casts = ['published_at' => 'datetime'];

    public function page()
    {
        return $this->belongsTo(Page::class);
    }

    public function scopePublished($query)
    {
        return $query->whereNotNull('published_at');
    }

    public function scopeVisibleToPublic($query)
    {
        return $query->published()->whereHas('page', fn ($pages) => static::eligiblePages($pages)->where('is_active', true));
    }

    public static function eligiblePages($query)
    {
        return $query->where(fn ($pages) => $pages->where('menu_group', static::PAGE_GROUP)->orWhereIn('slug', static::OTHER_REPORT_PAGES));
    }

    public static function acceptsPage(Page $page): bool
    {
        return $page->menu_group === static::PAGE_GROUP || in_array($page->slug, static::OTHER_REPORT_PAGES, true);
    }

    public function getReportMonthAttribute(): ?int
    {
        $period = trim((string) $this->period);
        if (preg_match('/^' . preg_quote((string) $this->year, '/') . '[-\/](0?[1-9]|1[0-2])$/', $period, $match)
            || preg_match('/^(0?[1-9]|1[0-2])[-\/]' . preg_quote((string) $this->year, '/') . '$/', $period, $match)) {
            return (int) $match[1];
        }

        $label = $period === '' || $period === (string) $this->year ? $this->title : $period;
        if (preg_match('/\b(semester|triwulan|kuartal|tahunan|caturwulan)\b/iu', $label)) {
            return null;
        }
        $pattern = '/\b(' . implode('|', self::MONTHS) . ')\b/iu';
        preg_match_all($pattern, $label, $matches);
        $months = array_unique(array_map('strtolower', $matches[0]));

        return count($months) === 1
            ? array_search(ucfirst(reset($months)), self::MONTHS, true) ?: null
            : null;
    }

    public function publicPreviewUrl(): ?string
    {
        if ($this->pdf_path) {
            return route('transparency-documents.download', $this);
        }

        if ($drive = DriveReportLink::parse($this->external_url)) {
            return $drive['preview'];
        }

        $url = $this->publicSourceUrl();
        if (str_starts_with($url, '/') && LegacyPageReports::source($this->external_url)) {
            return $url;
        }
        if (!filter_var($url, FILTER_VALIDATE_URL) || parse_url($url, PHP_URL_SCHEME) !== 'https') {
            return null;
        }
        $path = (string) parse_url($url, PHP_URL_PATH);
        return str_ends_with(strtolower($path), '.pdf') ? $url : null;
    }

    public function publicSourceUrl(): string
    {
        $url = (string) $this->external_url;
        if ($drive = DriveReportLink::parse($url)) {
            return $drive['source'];
        }

        $source = LegacyPageReports::source($url);
        $path = $source ? WordPressContent::filePath($source) : null;
        if (!$path) {
            return $url;
        }

        // The old host permits framing only on its own origin. Reuse the local uploads route on subdomains.
        $root = config('wordpress.archive_roots.main');
        if (filled($root) && is_file(rtrim($root, '/\\') . '/' . rawurldecode($path))) {
            return route('wordpress-uploads.file', ['path' => rawurldecode($path)], false);
        }

        return WordPressContent::fileUrl($path) ?? $url;
    }

    public function download()
    {
        $disk = Storage::disk('local');
        abort_unless($this->pdf_path && $disk->exists($this->pdf_path), 404);

        return $disk->download($this->pdf_path, (Str::slug($this->title) ?: 'dokumen') . '.pdf', [
            'Content-Type' => 'application/pdf',
            'X-Content-Type-Options' => 'nosniff',
            'Cache-Control' => 'private, no-store',
        ]);
    }

    public function preview()
    {
        $disk = Storage::disk('local');
        abort_unless($this->pdf_path && $disk->exists($this->pdf_path), 404);

        $response = response()->file($disk->path($this->pdf_path), [
            'Content-Type' => 'application/pdf',
            'X-Content-Type-Options' => 'nosniff',
            'Cache-Control' => 'private, no-store',
        ]);

        $response->setPrivate();
        return $response->setContentDisposition('inline', (Str::slug($this->title) ?: 'dokumen') . '.pdf');
    }
}

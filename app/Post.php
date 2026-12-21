<?php

namespace App;

use Illuminate\Database\Eloquent\Model;
use App\User;
use App\Support\WordPressContent;
use Illuminate\Support\Str;

class Post extends Model
{
    const STATUS_DRAFT = 'draft';
    const STATUS_REVIEW = 'review';
    const STATUS_PUBLISHED = 'published';
    const STATUS_ARCHIVED = 'archived';

    const NEWS_SCOPE_TERKINI = 'terkini';
    const NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT = 'peradilan-agama-papua-barat';

    const ANNOUNCEMENT_CATEGORY_PTA_PAPUA_BARAT = 'pta-papua-barat';
    const ANNOUNCEMENT_CATEGORY_MAHKAMAH_AGUNG = 'mahkamah-agung';
    const ANNOUNCEMENT_CATEGORY_BADILAG = 'badilag';
    const ANNOUNCEMENT_CATEGORY_LAIN_LAIN = 'lain-lain';

    protected $fillable = ['title', 'slug', 'content', 'excerpt', 'image', 'category', 'post_category_id', 'news_scope', 'satker_name', 'announcement_category', 'workflow_status', 'published_at', 'is_published', 'user_id'];

    protected $casts = [
        'is_published' => 'boolean',
        'published_at' => 'datetime',
    ];

    public function getImageUrlAttribute()
    {
        return $this->image ? asset('storage/' . $this->image) : WordPressContent::imageUrl($this->wordpress_cover_path);
    }

    public static function sanitizeExcerpt($value, $limit = null)
    {
        $cleaned = html_entity_decode(strip_tags((string) $value), ENT_QUOTES | ENT_HTML5, 'UTF-8');
        $cleaned = str_replace("\xC2\xA0", ' ', $cleaned);
        $cleaned = preg_replace('/\s+/u', ' ', trim($cleaned));

        if ($limit) {
            return Str::limit($cleaned, $limit);
        }

        return $cleaned;
    }

    public static function generateUniqueSlug($title, $ignoreId = null)
    {
        $baseSlug = Str::slug($title);
        $slug = $baseSlug !== '' ? $baseSlug : 'post';
        $maxLength = 255;
        $counter = 2;

        if (Str::length($slug) > $maxLength) {
            $slug = Str::limit($slug, $maxLength, '');
        }

        $candidate = $slug;

        while (static::query()
            ->when($ignoreId, function ($query) use ($ignoreId) {
                $query->where('id', '!=', $ignoreId);
            })
            ->where('slug', $candidate)
            ->exists()) {
            $suffix = '-' . $counter;
            $candidate = Str::limit($slug, $maxLength - Str::length($suffix), '') . $suffix;
            $counter++;
        }

        return $candidate;
    }

    public static function newsScopeOptions()
    {
        return [
            self::NEWS_SCOPE_TERKINI => 'Berita Terkini',
            self::NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT => 'Berita Peradilan Agama Papua Barat',
        ];
    }

    public static function announcementCategoryOptions()
    {
        return [
            self::ANNOUNCEMENT_CATEGORY_PTA_PAPUA_BARAT => 'PTA Papua Barat',
            self::ANNOUNCEMENT_CATEGORY_MAHKAMAH_AGUNG => 'Mahkamah Agung',
            self::ANNOUNCEMENT_CATEGORY_BADILAG => 'Badilag',
            self::ANNOUNCEMENT_CATEGORY_LAIN_LAIN => 'Lain-lain',
        ];
    }

    public static function workflowStatusOptions()
    {
        return [
            self::STATUS_DRAFT => 'Draft',
            self::STATUS_REVIEW => 'Menunggu Review',
            self::STATUS_PUBLISHED => 'Published',
            self::STATUS_ARCHIVED => 'Archived',
        ];
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function photos()
    {
        return $this->hasMany(PostPhoto::class)->orderBy('order');
    }

    public function postCategory()
    {
        return $this->belongsTo(PostCategory::class);
    }

    public function scopePublished($query)
    {
        return $query->where(function ($innerQuery) {
            $innerQuery->where('workflow_status', self::STATUS_PUBLISHED)
                ->orWhere(function ($legacyQuery) {
                    $legacyQuery->whereNull('workflow_status')->where('is_published', true);
                });
        });
    }

    public function scopeWorkflowStatus($query, $status)
    {
        if (!$status) {
            return $query;
        }

        return $query->where('workflow_status', $status);
    }

    public function scopeBerita($query)
    {
        return $query->where('category', 'berita');
    }

    public function scopeLeadershipAgenda($query)
    {
        return $query->whereHas('postCategory', fn ($category) => $category->active()
            ->where('slug', PostCategory::LEADERSHIP_AGENDA));
    }

    public function scopePengumuman($query)
    {
        return $query->where('category', 'pengumuman');
    }

    public function scopeNewsScope($query, $newsScope)
    {
        if (!$newsScope) {
            return $query;
        }

        if ($newsScope === self::NEWS_SCOPE_TERKINI) {
            return $query->where(function ($innerQuery) use ($newsScope) {
                $innerQuery->where('news_scope', $newsScope)
                    ->orWhereNull('news_scope');
            });
        }

        return $query->where('news_scope', $newsScope);
    }

    public function scopeAnnouncementCategory($query, $announcementCategory)
    {
        if (!$announcementCategory) {
            return $query;
        }

        return $query->where('announcement_category', $announcementCategory);
    }

    public function scopeOwnedBy($query, User $user)
    {
        return $query->where('user_id', $user->id);
    }

    public function isFromPapeda(): bool
    {
        return $this->papeda_letter_id !== null || $this->papeda_outgoing_letter_id !== null;
    }

    public function papedaAnnouncementPdfUrl(): ?string
    {
        if (!$this->papeda_outgoing_letter_id || !$this->papeda_has_pdf) {
            return null;
        }

        $feed = (string) config('services.papeda.announcement_url');
        if (!filter_var($feed, FILTER_VALIDATE_URL) || parse_url($feed, PHP_URL_SCHEME) !== 'https') {
            return null;
        }

        $url = new \GuzzleHttp\Psr7\Uri($feed);
        $path = rtrim($url->getPath(), '/') . '/surat-keluar/' . (int) $this->papeda_outgoing_letter_id . '/pdf';

        return (string) $url->withPath($path)->withQuery('')->withFragment('');
    }

    public function canBeManagedBy(User $user)
    {
        if ($this->isFromPapeda()) {
            return false;
        }

        if ($user->isAdmin()) {
            return true;
        }

        if (!$user->canWriteNews() || $this->isPublishedStatus() || (int) $this->user_id !== (int) $user->id) {
            return false;
        }

        if ($this->news_scope === self::NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT) {
            return $this->category === 'berita' && $user->isAuthorSatker();
        }

        return $user->isAuthor();
    }

    public function getAnnouncementCategoryLabelAttribute()
    {
        return static::announcementCategoryOptions()[$this->announcement_category] ?? null;
    }

    public function getNewsScopeLabelAttribute()
    {
        return static::newsScopeOptions()[$this->news_scope] ?? null;
    }

    public function getSourceAgencyLabelAttribute()
    {
        if ($this->news_scope === self::NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT && $this->satker_name) {
            return $this->satker_name;
        }

        if (!$this->relationLoaded('user') || !$this->user) {
            return null;
        }

        if ($this->news_scope === self::NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT && $this->user->isAuthorSatker()) {
            return $this->user->satker_name ?: $this->user->name;
        }

        return 'PTA Papua Barat';
    }

    public function getExcerptPlainAttribute()
    {
        return static::sanitizeExcerpt($this->excerpt);
    }

    public function getWorkflowStatusLabelAttribute()
    {
        return static::workflowStatusOptions()[$this->workflow_status ?: ($this->is_published ? self::STATUS_PUBLISHED : self::STATUS_DRAFT)] ?? 'Draft';
    }

    public function isPublishedStatus()
    {
        return ($this->workflow_status ?: ($this->is_published ? self::STATUS_PUBLISHED : self::STATUS_DRAFT)) === self::STATUS_PUBLISHED;
    }
}

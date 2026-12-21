<?php

namespace App\Support;

use App\Post;
use Carbon\CarbonImmutable;

class PapedaAnnouncements
{
    public const LOCK = 'papeda-announcements';

    private const CATEGORIES = [
        'pta_papua_barat' => Post::ANNOUNCEMENT_CATEGORY_PTA_PAPUA_BARAT,
        'mahkamah_agung' => Post::ANNOUNCEMENT_CATEGORY_MAHKAMAH_AGUNG,
        'badilag' => Post::ANNOUNCEMENT_CATEGORY_BADILAG,
        'non_mahkamah_agung' => Post::ANNOUNCEMENT_CATEGORY_LAIN_LAIN,
    ];

    public static function fields(): array
    {
        return [
            'title' => 'required|string|max:255',
            'sender_type' => 'required|in:' . implode(',', array_keys(self::CATEGORIES)),
            'published_at' => 'required|date_format:Y-m-d\TH:i:sP',
            'has_pdf' => 'sometimes|required|boolean',
        ];
    }

    public function publish(int $id, array $item, string $source = 'incoming'): void
    {
        $column = $this->sourceColumn($source);
        $post = Post::where($column, $id)->first() ?? new Post();
        $title = trim($item['title']);
        $publishedAt = CarbonImmutable::parse($item['published_at'])->setTimezone(config('app.timezone'));

        $post->forceFill([
            $column => $id,
            'papeda_has_pdf' => $source === 'outgoing' && (bool) ($item['has_pdf'] ?? false),
            'title' => $title,
            'slug' => $post->slug ?? Post::generateUniqueSlug('pengumuman-papeda-' . ($source === 'outgoing' ? 'surat-keluar-' : '') . $id),
            'content' => '<p>' . e($title) . '</p>',
            'category' => 'pengumuman',
            'announcement_category' => self::CATEGORIES[$item['sender_type']],
            'workflow_status' => Post::STATUS_PUBLISHED,
            'is_published' => true,
            'published_at' => $publishedAt,
            'created_at' => $publishedAt,
        ])->save();
    }

    public function withdrawMissing(array $activeIds, string $source = 'incoming'): int
    {
        $column = $this->sourceColumn($source);

        return $this->published($column)->whereIntegerNotInRaw($column, $activeIds)->update($this->archived());
    }

    public function withdraw(int $id, string $source = 'incoming'): void
    {
        $column = $this->sourceColumn($source);
        $this->published($column)->where($column, $id)->update($this->archived());
    }

    private function sourceColumn(string $source): string
    {
        return $source === 'outgoing' ? 'papeda_outgoing_letter_id' : 'papeda_letter_id';
    }

    private function published(string $column)
    {
        return Post::published()->pengumuman()->whereNotNull($column);
    }

    private function archived(): array
    {
        return ['workflow_status' => Post::STATUS_ARCHIVED, 'is_published' => false];
    }
}

<?php

namespace App\Support;

use App\Post;
use Carbon\CarbonImmutable;

class PapedaAnnouncements
{
    public const LOCK = 'papeda-announcements';

    private const CATEGORIES = [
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
        ];
    }

    public function publish(int $id, array $item): void
    {
        $post = Post::where('papeda_letter_id', $id)->first() ?? new Post();
        $title = trim($item['title']);
        $publishedAt = CarbonImmutable::parse($item['published_at'])->setTimezone(config('app.timezone'));

        $post->forceFill([
            'papeda_letter_id' => $id,
            'title' => $title,
            'slug' => $post->slug ?? Post::generateUniqueSlug('pengumuman-papeda-' . $id),
            'content' => '<p>' . e($title) . '</p>',
            'category' => 'pengumuman',
            'announcement_category' => self::CATEGORIES[$item['sender_type']],
            'workflow_status' => Post::STATUS_PUBLISHED,
            'is_published' => true,
            'published_at' => $publishedAt,
            'created_at' => $publishedAt,
        ])->save();
    }

    public function withdrawMissing(array $activeIds): int
    {
        return $this->published()->whereIntegerNotInRaw('papeda_letter_id', $activeIds)->update($this->archived());
    }

    public function withdraw(int $id): void
    {
        $this->published()->where('papeda_letter_id', $id)->update($this->archived());
    }

    private function published()
    {
        return Post::published()->pengumuman()->whereNotNull('papeda_letter_id');
    }

    private function archived(): array
    {
        return ['workflow_status' => Post::STATUS_ARCHIVED, 'is_published' => false];
    }
}

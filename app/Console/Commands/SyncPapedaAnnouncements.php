<?php

namespace App\Console\Commands;

use App\Support\PapedaAnnouncements;
use Illuminate\Console\Command;
use Illuminate\Http\Client\ConnectionException;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Validator;

class SyncPapedaAnnouncements extends Command
{
    protected $signature = 'papeda:sync-announcements';

    protected $description = 'Synchronize published letters from PAPEDA into PTA announcements';

    public function handle(PapedaAnnouncements $announcements): int
    {
        $url = (string) config('services.papeda.announcement_url');
        $token = (string) config('services.papeda.announcement_token');
        if (blank($token) || !filter_var($url, FILTER_VALIDATE_URL) || parse_url($url, PHP_URL_SCHEME) !== 'https') {
            $this->error('Atur token dan URL HTTPS sinkronisasi PAPEDA terlebih dahulu.');

            return self::FAILURE;
        }

        // Lock before fetching so a snapshot cannot overwrite an immediate write.
        $status = Cache::store('file')->lock(PapedaAnnouncements::LOCK, 30)->get(
            fn () => $this->sync($announcements, $url, $token)
        );

        return $status === false ? self::SUCCESS : $status;
    }

    private function sync(PapedaAnnouncements $writer, string $url, string $token): int
    {
        try {
            $response = Http::acceptJson()->withoutRedirecting()->connectTimeout(3)->timeout(8)
                ->withHeaders(['X-Papeda-Announcement-Token' => $token])->get($url);
        } catch (ConnectionException) {
            $this->error('PAPEDA tidak dapat dihubungi. Pengumuman belum diperbarui.');

            return self::FAILURE;
        }

        $rules = [
            'announcements' => 'present|array|list',
            'announcements.*.id' => 'required|integer|min:1',
            'announcements.*.source' => 'sometimes|required|in:incoming,outgoing',
        ];
        foreach (PapedaAnnouncements::fields() as $key => $rule) {
            $rules['announcements.*.' . $key] = $rule;
        }
        $validator = Validator::make(['announcements' => $response->json('announcements')], $rules);
        if (!$response->ok() || $validator->fails()) {
            $this->error('Daftar pengumuman PAPEDA tidak valid. Pengumuman belum diperbarui.');

            return self::FAILURE;
        }

        $announcements = $validator->validated()['announcements'];
        $bySource = collect($announcements)->groupBy(fn ($item) => $item['source'] ?? 'incoming');
        foreach ($bySource as $items) {
            if ($items->pluck('id')->unique()->count() !== $items->count()) {
                $this->error('Daftar pengumuman PAPEDA berisi ID ganda dalam satu sumber.');
                return self::FAILURE;
            }
        }

        // ponytail: the feed is a full snapshot so withdrawals need no separate stream.
        $withdrawn = DB::transaction(function () use ($bySource, $writer) {
            $withdrawn = 0;
            foreach (['incoming', 'outgoing'] as $source) {
                $items = $bySource->get($source, collect());
                foreach ($items as $item) {
                    $writer->publish($item['id'], $item, $source);
                }
                $withdrawn += $writer->withdrawMissing($items->pluck('id')->all(), $source);
            }
            return $withdrawn;
        });

        $this->info(sprintf('%d pengumuman PAPEDA aktif; %d ditarik.', count($announcements), $withdrawn));

        return self::SUCCESS;
    }
}

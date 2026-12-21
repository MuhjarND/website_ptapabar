<?php

namespace App\Http\Controllers;

use App\Support\PapedaAnnouncements;
use Illuminate\Contracts\Cache\LockTimeoutException;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;

class PapedaAnnouncementController extends Controller
{
    public function __invoke(Request $request, PapedaAnnouncements $announcements): JsonResponse
    {
        $token = (string) config('services.papeda.announcement_push_token');
        abort_if(blank($token) || !hash_equals($token, (string) $request->header('X-Papeda-Announcement-Token')), 401);
        $source = $request->route('source', 'incoming');

        $rules = [
            'id' => 'required|integer|min:1',
            'announcement' => 'present|nullable|array:title,sender_type,published_at,has_pdf',
        ];
        if ($request->input('announcement') !== null) {
            foreach (PapedaAnnouncements::fields() as $key => $rule) {
                $rules['announcement.' . $key] = $rule;
            }
            if ($source === 'outgoing') {
                $rules['announcement.sender_type'] = 'required|in:pta_papua_barat';
            }
        }
        $data = $request->validate($rules);

        try {
            Cache::store('file')->lock(PapedaAnnouncements::LOCK, 30)->block(2, function () use ($announcements, $data, $source) {
                if ($data['announcement'] === null) {
                    $announcements->withdraw($data['id'], $source);
                } else {
                    $announcements->publish($data['id'], $data['announcement'], $source);
                }
            });
        } catch (LockTimeoutException) {
            abort(503, 'Sinkronisasi PAPEDA sedang berlangsung.');
        }

        return response()->json(['synced' => true])->header('Cache-Control', 'no-store');
    }
}

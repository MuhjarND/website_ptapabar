<?php

namespace App\Support;

use Dom\HTMLDocument;

final class DriveReportLink
{
    public static function fromIframeMarkup(?string $markup): ?array
    {
        $markup = trim($markup ?? '');
        if (str_starts_with($markup, '&lt;')) {
            $markup = html_entity_decode($markup, ENT_QUOTES | ENT_HTML5, 'UTF-8');
        }
        if (!preg_match('~^<(?:div|iframe)\b~i', $markup) || !str_contains($markup, 'drive.google.com/')) {
            return null;
        }

        $body = HTMLDocument::createFromString('<!doctype html><html><body>' . $markup, LIBXML_NOERROR, 'UTF-8')->body;
        $frames = $body->querySelectorAll('iframe');
        if ($frames->length !== 1 || trim($body->textContent) !== '' || $body->querySelector(':not(div,iframe)')) {
            return null;
        }

        $frame = $frames->item(0);
        $drive = self::parse($frame->getAttribute('data-src')) ?? self::parse($frame->getAttribute('src'));
        return $drive && !$drive['folder'] ? $drive : null;
    }

    public static function parse(?string $url): ?array
    {
        $url = trim((string) $url);
        if (!filter_var($url, FILTER_VALIDATE_URL)) {
            return null;
        }
        $parts = parse_url($url);
        if (($parts['scheme'] ?? null) !== 'https' || ($parts['host'] ?? null) !== 'drive.google.com'
            || isset($parts['user']) || isset($parts['pass']) || isset($parts['port'])) {
            return null;
        }

        $path = $parts['path'] ?? '';
        parse_str($parts['query'] ?? '', $query);
        $folder = false;
        if (preg_match('~^/file/(?:u/\d+/)?d/([A-Za-z0-9_-]+)(?:/|$)~D', $path, $match)) {
            $id = $match[1];
        } elseif (preg_match('~^/drive/(?:u/\d+/)?folders/([A-Za-z0-9_-]+)/?$~D', $path, $match)) {
            $id = $match[1];
            $folder = true;
        } elseif (in_array($path, ['/open', '/uc', '/embeddedfolderview'], true) && self::validId($query['id'] ?? null)) {
            $id = $query['id'];
            $folder = $path === '/embeddedfolderview';
        } else {
            return null;
        }

        $resource = self::validId($query['resourcekey'] ?? null) ? 'resourcekey=' . $query['resourcekey'] : '';
        $suffix = $resource !== '' ? '?' . $resource : '';
        $base = 'https://drive.google.com';
        $source = $base . ($folder ? '/drive/folders/' . $id : '/file/d/' . $id . '/view');

        return [
            'key' => $source,
            'source' => $source . $suffix,
            'preview' => $folder ? $base . '/embeddedfolderview?id=' . $id . ($resource !== '' ? '&' . $resource : '') . '#list'
                : $base . '/file/d/' . $id . '/preview' . $suffix,
            'folder' => $folder,
        ];
    }

    private static function validId(mixed $value): bool
    {
        return is_string($value) && preg_match('/\A[A-Za-z0-9_-]+\z/', $value) === 1;
    }
}

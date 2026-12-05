<?php

namespace App\Support;

use Dom\AdjacentPosition;
use Dom\HTMLDocument;

final class SimtepaProfile
{
    private const HOST = 'simtepa.mahkamahagung.go.id';

    public static function render(?string $content): string
    {
        $html = $content ?? '';
        if (!str_contains($html, self::HOST)) {
            return $html;
        }

        if (self::isProfileUrl(trim($html))) {
            return self::embed(trim($html));
        }

        $document = HTMLDocument::createFromString('<!doctype html><html><body>' . $html . '</body></html>', LIBXML_NOERROR, 'UTF-8');
        $profiles = [];
        foreach ($document->body->querySelectorAll('p') as $paragraph) {
            $url = trim($paragraph->textContent);
            if ($paragraph->childElementCount !== 0) {
                $link = $paragraph->firstElementChild;
                if ($paragraph->childElementCount !== 1 || $link->localName !== 'a' || $url !== trim($link->textContent)) {
                    continue;
                }
                $url = trim($link->getAttribute('href') ?? '');
            }

            if (self::isProfileUrl($url)) {
                $profiles[] = [$paragraph, $url];
            }
        }

        foreach ($profiles as [$paragraph, $url]) {
            $paragraph->insertAdjacentHTML(AdjacentPosition::BeforeBegin, self::embed($url));
            $paragraph->remove();
        }

        return $profiles ? $document->body->innerHTML : $html;
    }

    private static function isProfileUrl(string $url): bool
    {
        return preg_match('~\Ahttps://simtepa\.mahkamahagung\.go\.id/share/profil_[a-z0-9_]+/html/[a-f0-9]{32}\z~', $url) === 1;
    }

    private static function embed(string $url): string
    {
        return view('public.partials.simtepa-profile', compact('url'))->render();
    }
}

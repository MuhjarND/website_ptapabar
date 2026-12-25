<?php

namespace App\Support;

use Dom\Element;
use Dom\HTMLDocument;
use Illuminate\Support\Str;

final class LegacyPageReports
{
    public static function source(?string $url): ?string
    {
        $url = trim((string) $url);
        if (preg_match('~^(?:https?:)?//(?:www\.)?pta-papuabarat\.go\.id/wp-content/uploads/|^/wp-content/uploads/~i', $url)
            || str_starts_with($url, rtrim(config('wordpress.media_url') ?? WordPressContent::ORIGIN . '/wp-content/uploads', '/') . '/')) {
            $file = WordPressContent::filePath($url);
            if ($file && str_ends_with(strtolower($file), '.pdf')) {
                return WordPressContent::ORIGIN . '/wp-content/uploads/' . $file;
            }
        }

        return preg_match('~^https://drive\.google\.com/file/d/([A-Za-z0-9_-]+)(?:[/?#]|$)~D', $url, $match)
            ? 'https://drive.google.com/file/d/' . $match[1] . '/view' : null;
    }

    public static function extract(?string $html, string $pageTitle): array
    {
        if (!$html || !preg_match('~wp-content/uploads/|\.pdf\b|drive\.google\.com/file/d/~i', $html)) {
            return [$html, []];
        }

        $dom = HTMLDocument::createFromString('<!doctype html><html><body>' . $html, LIBXML_NOERROR, 'UTF-8');
        $reports = $links = $usedHeadings = $reportTables = [];
        $heading = null;
        foreach ($dom->body->querySelectorAll('h1,h2,h3,h4,h5,h6,p,a,iframe,embed,object') as $node) {
            $tag = $node->localName;
            $text = Str::squish($node->textContent);
            if (str_starts_with($tag, 'h') || ($tag === 'p' && preg_match('/^(?:Tahun(?: Anggaran)?\s+)?(?:19|20)\d{2}(?:\s|$)/iu', $text) && !$node->querySelector('a'))) {
                $heading = $node;
                continue;
            }
            $url = self::source(match ($tag) {
                'a' => $node->getAttribute('href'),
                'object' => $node->getAttribute('data'),
                'p' => $node->childElementCount === 0 ? $text : null,
                default => $node->getAttribute('src'),
            });
            if (!$url) {
                continue;
            }

            $headingText = Str::squish($heading?->textContent ?? '');
            $row = $node->closest('tr');
            $rowLabel = Str::squish($row?->firstElementChild?->textContent ?? '');
            $filename = rawurldecode(pathinfo(parse_url($url, PHP_URL_PATH), PATHINFO_FILENAME));
            $label = str_replace('_', ' ', $filename);
            $year = self::year($rowLabel) ?? self::year($label) ?? self::year($text) ?? self::year($headingText);
            if (!$year && preg_match('~/wp-content/uploads/((?:19|20)\d{2})/\d{2}/~', $url, $match)) {
                $year = (int) $match[1];
            }
            if (!$year) {
                continue;
            }

            $period = preg_match('/(?<!\d)((?:19|20)\d{2})\s*[-\x{2013}]\s*((?:19|20)\d{2})(?!\d)/u', $headingText, $range)
                ? $range[1] . '-' . $range[2] : null;
            $titleFromLink = $text !== '' && !in_array(strtolower($text), ['buka dokumen', 'download', 'unduh', 'klik di sini', 'pdf', 'lihat'], true) && !str_contains($text, '://');
            $namedHeading = $headingText !== '' && !preg_match('/^(?:Tahun(?: Anggaran)?\s+)?\d{4}\s*(?:[-\x{2013}]\s*\d{4})?$/iu', $headingText);
            $title = $namedHeading && self::year($headingText) ? $headingText
                : ($titleFromLink ? str_replace('_', ' ', $text) : (str_contains($url, '/wp-content/uploads/') ? $label : "$pageTitle $year"));
            $budgetCode = preg_match('/\bDIPA\s*(0[14])\b/i', $headingText, $code) ? 'DIPA ' . $code[1] : null;
            $table = $row?->closest('table');
            $header = $table?->querySelector('tr');
            if ($header && $header->childElementCount === 2
                && strtolower(trim($header->firstElementChild->textContent)) === 'periode'
                && strtolower(trim($header->lastElementChild->textContent)) === 'lampiran') {
                $reportTables[spl_object_id($table)] = $table;
                $period = $rowLabel !== '' ? Str::limit($rowLabel, 80, '') : $period;
                $title = trim(implode(' ', array_filter([$pageTitle, $budgetCode, $period])));
            }

            if (!isset($reports[$url]) || $titleFromLink && !$namedHeading) {
                $reports[$url] = ['title' => Str::limit($title, 255, ''), 'year' => $year, 'period' => $period, 'budget_code' => $budgetCode, 'external_url' => $url];
            }
            $links[] = $node;
            if ($heading) {
                $usedHeadings[spl_object_id($heading)] = $heading;
            }
        }

        foreach ($links as $node) {
            $parent = $node->parentElement;
            $node->remove();
            while ($parent && in_array($parent->localName, ['p', 'div', 'span', 'strong', 'figure'], true)
                && $parent->childElementCount === 0 && trim($parent->textContent) === '') {
                $empty = $parent;
                $parent = $empty->parentElement;
                $empty->remove();
            }
        }
        foreach ($reportTables as $table) {
            foreach ($table->querySelectorAll('tr') as $row) {
                $cell = $row->lastElementChild;
                if ($row->childElementCount === 2 && trim($cell->textContent) === '' && !$cell->querySelector('a,img,iframe,object,embed')) {
                    $row->remove();
                }
            }
            if ($table->querySelectorAll('tr')->length === 1) {
                $wrapper = $table->parentElement;
                $table->remove();
                if ($wrapper?->localName === 'figure' && $wrapper->childElementCount === 0 && trim($wrapper->textContent) === '') {
                    $wrapper->remove();
                }
            }
        }
        // Drop standalone year headings only when no other content follows in that section.
        foreach ($usedHeadings as $node) {
            $text = Str::squish($node->textContent);
            if (!preg_match('/^(?:Tahun(?: Anggaran)?\s+)?\d{4}(?:\s*[-\x{2013}]\s*\d{4}|\s+DIPA\s+0[14])?$/iu', $text)) {
                continue;
            }
            $next = $node->nextSibling;
            while ($next && trim($next->textContent) === '' && !($next instanceof Element && ($next->localName === 'img' || $next->querySelector('img,iframe,object,embed,a')))) {
                $next = $next->nextSibling;
            }
            if (!$next || $next instanceof Element && preg_match('/^h[1-6]$/', $next->localName)) {
                $node->remove();
            }
        }

        return [$reports ? trim($dom->body->innerHTML) : $html, $reports];
    }

    private static function year(string $value): ?int
    {
        return preg_match('/(?<!\d)((?:19|20)\d{2})(?!\d)/', $value, $match) ? (int) $match[1] : null;
    }
}

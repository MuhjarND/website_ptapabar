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

        if ($drive = DriveReportLink::parse($url)) {
            return $drive['source'];
        }
        $parts = filter_var($url, FILTER_VALIDATE_URL) ? parse_url($url) : [];
        return ($parts['scheme'] ?? null) === 'https' && !isset($parts['user']) && !isset($parts['pass'])
            && str_ends_with(strtolower($parts['path'] ?? ''), '.pdf') ? $url : null;
    }

    public static function sourceKey(?string $url): ?string
    {
        return DriveReportLink::parse($url)['key'] ?? self::source($url);
    }

    public static function extract(?string $html, string $pageTitle): array
    {
        if (!$html || !preg_match('~\.pdf\b|drive\.google\.com/~i', $html)) {
            return [$html, []];
        }

        $dom = HTMLDocument::createFromString('<!doctype html><html><body>' . $html, LIBXML_NOERROR, 'UTF-8');
        $reports = $links = $usedHeadings = $reportTables = [];
        $headings = [];
        foreach ($dom->body->querySelectorAll('h1,h2,h3,h4,h5,h6,p,pre,a,iframe,embed,object') as $node) {
            $tag = $node->localName;
            $text = Str::squish($node->textContent);
            if (str_starts_with($tag, 'h') || ($tag === 'p' && !$node->querySelector('a,iframe,embed,object')
                && preg_match('/^(?:Tahun(?: Anggaran)?\s*[:.-]?\s*|Periode\s*[:.-]?\s*|T\.?A\.?\s*)?(?:19|20)\d{2}(?!\d)/iu', $text))) {
                $level = $tag === 'p' ? 2 : (int) $tag[1];
                $headings = array_filter($headings, fn ($key) => $key < $level, ARRAY_FILTER_USE_KEY);
                $headings[$level] = $node;
                continue;
            }
            $url = self::source(match ($tag) {
                'a' => $node->getAttribute('href'),
                'object' => $node->getAttribute('data'),
                'p' => !$node->querySelector('a,iframe,embed,object') ? $text : null,
                default => $node->getAttribute('data-src') ?: $node->getAttribute('src'),
            });
            $url ??= match ($tag) {
                'iframe' => self::source($node->getAttribute('src')) ?? DriveReportLink::fromIframeMarkup($node->getAttribute('srcdoc'))['source'] ?? null,
                'p', 'pre' => !$node->querySelector('a,iframe,embed,object') ? (DriveReportLink::fromIframeMarkup($node->textContent)['source'] ?? null) : null,
                default => null,
            };
            if (!$url) {
                continue;
            }

            $heading = end($headings) ?: null;
            $headingText = Str::squish($heading?->textContent ?? '');
            $yearHeading = null;
            foreach (array_reverse($headings) as $candidate) {
                if (self::year($candidate->textContent)) {
                    $yearHeading = $candidate;
                    break;
                }
            }
            if ($text === '' && $tag !== 'a') {
                $text = Str::squish($node->getAttribute('title') ?? $node->getAttribute('aria-label') ?? '');
            }
            $row = $node->closest('tr');
            $rowLabel = Str::squish($row?->firstElementChild?->textContent ?? '');
            $drive = DriveReportLink::parse($url);
            $filename = rawurldecode(pathinfo(parse_url($url, PHP_URL_PATH), PATHINFO_FILENAME));
            $label = str_replace('_', ' ', $filename);
            $headingYear = self::year($yearHeading?->textContent ?? '');
            if ($drive) {
                $before = self::precedingLabel($node);
                $previousCell = $node->closest('td,th')?->previousElementSibling?->textContent ?? '';
                $linkYear = str_contains($text, '://') ? null : self::year($text);
                $year = $linkYear ?? self::year($before) ?? self::year($previousCell) ?? self::year($rowLabel) ?? $headingYear ?? self::year($pageTitle);
            } else {
                $year = self::year($rowLabel) ?? self::year($label) ?? self::year($text) ?? $headingYear;
            }
            if (!$year && preg_match('~/wp-content/uploads/((?:19|20)\d{2})/\d{2}/~', $url, $match)) {
                $year = (int) $match[1];
            }
            $year ??= 0;

            $period = preg_match('/(?<!\d)((?:19|20)\d{2})\s*[-\x{2013}]\s*((?:19|20)\d{2})(?!\d)/u', $headingText, $range)
                ? $range[1] . '-' . $range[2] : null;
            $titleFromLink = $text !== '' && !in_array(strtolower($text), ['buka dokumen', 'buka folder dokumen', 'download', 'unduh', 'klik di sini', 'pdf', 'lihat', 'google drive'], true) && !str_contains($text, '://');
            $namedHeading = $headingText !== '' && !preg_match('/^(?:Tahun(?: Anggaran)?\s+)?\d{4}\s*(?:[-\x{2013}]\s*\d{4})?$/iu', $headingText);
            $title = $namedHeading && self::year($headingText) ? $headingText
                : ($titleFromLink ? str_replace('_', ' ', $text) : (!$drive ? $label : "$pageTitle $year"));
            $budgetCode = preg_match('/\bDIPA\s*(0[14])\b/i', $headingText, $code) ? 'DIPA ' . $code[1] : null;
            if (($drive['folder'] ?? false) && !self::year($headingText)) {
                $budgetCode = null;
            }
            $table = $row?->closest('table');
            $header = $table?->querySelector('tr');
            $periodTable = $header && $header->childElementCount === 2
                && strtolower(trim($header->firstElementChild->textContent)) === 'periode'
                && strtolower(trim($header->lastElementChild->textContent)) === 'lampiran';
            if ($periodTable) {
                $reportTables[spl_object_id($table)] = $table;
                $period = $rowLabel !== '' ? Str::limit($rowLabel, 80, '') : $period;
                $title = trim(implode(' ', array_filter([$pageTitle, $budgetCode, $period])));
            } elseif ($drive) {
                $title = $titleFromLink ? $text : ($namedHeading && !$drive['folder'] ? $headingText : trim($pageTitle . ' ' . ($year ?: '')));
                if ($row && $row->childElementCount > 2 && ctype_digit($rowLabel)) {
                    $name = Str::squish($row->firstElementChild->nextElementSibling->textContent);
                    $title = $name . ($titleFromLink ? ' - ' . $title : ' - ' . $pageTitle);
                }
            }

            $key = $drive['key'] ?? $url;
            if (!isset($reports[$key]) || ($titleFromLink && !$namedHeading)) {
                $savedUrl = $reports[$key]['external_url'] ?? '';
                $reports[$key] = ['title' => Str::limit($title, 255, ''), 'year' => $year ?: ($reports[$key]['year'] ?? 0), 'period' => $period, 'budget_code' => $budgetCode, 'external_url' => str_contains($savedUrl, '?resourcekey=') ? $savedUrl : $url];
            } elseif ($drive && str_contains($url, '?resourcekey=')) {
                $reports[$key]['external_url'] = $url;
            }
            if (!$drive || !$table || $periodTable || $tag !== 'a') {
                $links[] = $node;
                foreach (array_filter([$heading, $yearHeading]) as $usedHeading) {
                    $usedHeadings[spl_object_id($usedHeading)] = $usedHeading;
                }
            } else {
                $node->setAttribute('data-report-source-key', $key);
            }
        }

        $titleCounts = array_count_values(array_column($reports, 'title'));
        $folderNumbers = [];
        foreach ($reports as $key => &$report) {
            $title = $report['title'];
            if ($titleCounts[$title] > 1 && str_starts_with($key, 'https://drive.google.com/drive/folders/')) {
                $folderNumbers[$title] = ($folderNumbers[$title] ?? 0) + 1;
                $report['title'] = Str::limit($title, 240, '') . ' - Folder ' . $folderNumbers[$title];
            }
        }
        unset($report);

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
            if (!preg_match('/^(?:(?:Tahun(?: Anggaran)?\s+)?\d{4}(?:\s*[-\x{2013}]\s*\d{4}|\s+DIPA\s+0[14])?|DIPA\s+0[14])$/iu', $text)) {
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

    public static function linkTableReferences(?string $html, iterable $documents): ?string
    {
        if (!$html || !str_contains($html, 'data-report-source-key=')) {
            return $html;
        }

        $bySource = [];
        foreach ($documents as $document) {
            foreach ([$document->external_url, $document->source] as $url) {
                if ($key = self::sourceKey($url)) {
                    $bySource[$key] ??= 'berkas-' . $document->id;
                }
            }
        }
        $body = HTMLDocument::createFromString('<!doctype html><html><body>' . $html, LIBXML_NOERROR, 'UTF-8')->body;
        foreach ($body->querySelectorAll('a[data-report-source-key]') as $link) {
            $id = $bySource[$link->getAttribute('data-report-source-key')] ?? null;
            $link->removeAttribute('data-report-source-key');
            if ($id) {
                $link->setAttribute('href', '#' . $id);
                $link->setAttribute('data-report-reference', $id);
                $link->removeAttribute('target');
            } else {
                $link->removeAttribute('href');
            }
        }

        return $body->innerHTML;
    }

    private static function year(string $value): ?int
    {
        return preg_match('/(?<!\d)((?:19|20)\d{2})(?!\d)/', $value, $match) ? (int) $match[1] : null;
    }

    private static function precedingLabel(Element $node): string
    {
        $label = '';
        do {
            for ($sibling = $node->previousSibling; $sibling; $sibling = $sibling->previousSibling) {
                if ($sibling instanceof Element && !in_array($sibling->localName, ['span', 'strong', 'b', 'em', 'i', 'small', 'br'], true)) {
                    break 2;
                }
                if ($sibling instanceof Element && $sibling->querySelector('a,iframe,embed,object')) {
                    break 2;
                }
                if ($sibling instanceof Element || $sibling->nodeType === XML_TEXT_NODE) {
                    $label = $sibling->textContent . ' ' . $label;
                }
            }
            $node = $node->parentElement;
        } while ($node && in_array($node->localName, ['span', 'strong', 'b', 'em', 'i', 'small'], true));

        return $label;
    }
}

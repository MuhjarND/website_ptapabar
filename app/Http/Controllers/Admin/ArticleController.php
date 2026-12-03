<?php

namespace App\Http\Controllers\Admin;

use App\Article;
use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Validation\ValidationException;
use Illuminate\Validation\Rule;

class ArticleController extends Controller
{
    public function index()
    {
        $articles = Article::when(!auth()->user()->isAdmin(), fn ($query) => $query->where('user_id', auth()->id()))
            ->orderByDesc('pending_review')->orderBy('order')->latest()->paginate(20);

        return view('admin.articles.index', compact('articles'));
    }

    public function create()
    {
        $categoryOptions = Article::categoryOptions();

        return view('admin.articles.create', compact('categoryOptions'));
    }

    public function store(Request $request)
    {
        $data = $this->validateArticle($request);
        $data['content'] = $data['content'] ?? '';
        $data['slug'] = Article::generateUniqueSlug($data['title']);
        $data['excerpt'] = Article::sanitizeExcerpt(($data['excerpt'] ?? '') ?: ($data['content'] ?: 'Dokumen artikel tersedia dalam format PDF.'), 220);
        $data['order'] = $data['order'] ?? 0;
        $data['is_active'] = $request->user()->isAdmin() && $request->boolean('is_active');
        $data['pending_review'] = !$request->user()->isAdmin() && $request->boolean('pending_review');
        $data['user_id'] = $request->user()->id;

        if ($request->hasFile('pdf_file')) {
            $data['pdf_file'] = $request->file('pdf_file')->store('article-pdfs', 'local');
        }

        $data['image'] = '';

        Article::create($data);

        return redirect()->route('admin.articles.index')->with('success', 'Artikel berhasil ditambahkan.');
    }

    public function edit(Article $article)
    {
        $this->authorizeEdit($article);
        $categoryOptions = Article::categoryOptions();

        return view('admin.articles.edit', compact('article', 'categoryOptions'));
    }

    public function update(Request $request, Article $article)
    {
        $this->authorizeEdit($article);
        $data = $this->validateArticle($request, $article);
        $data['content'] = $data['content'] ?? '';
        $data['slug'] = Article::generateUniqueSlug($data['title'], $article->id);
        $data['excerpt'] = Article::sanitizeExcerpt(($data['excerpt'] ?? '') ?: ($data['content'] ?: 'Dokumen artikel tersedia dalam format PDF.'), 220);
        $data['order'] = $data['order'] ?? 0;
        $data['is_active'] = $request->user()->isAdmin() && $request->boolean('is_active');
        $data['pending_review'] = !$request->user()->isAdmin() && $request->boolean('pending_review');
        $oldFile = $article->pdf_file;
        $oldDisk = $article->pdfDisk();

        if ($request->hasFile('pdf_file')) {
            $data['pdf_file'] = $request->file('pdf_file')->store('article-pdfs', 'local');
        } elseif (!empty($data['pdf_url']) && $article->pdf_file) {
            $data['pdf_file'] = null;
        }

        $data['image'] = $article->image ?: '';
        $article->update($data);
        if ($oldFile && $oldFile !== $article->pdf_file) {
            Storage::disk($oldDisk)->delete($oldFile);
        }

        return redirect()->route('admin.articles.index')->with('success', 'Artikel berhasil diperbarui.');
    }

    public function destroy(Article $article)
    {
        $this->authorizeEdit($article);
        if ($article->pdf_file) {
            Storage::disk($article->pdfDisk())->delete($article->pdf_file);
        }

        $article->delete();

        return redirect()->route('admin.articles.index')->with('success', 'Artikel berhasil dihapus.');
    }

    public function download(Article $article)
    {
        abort_unless(auth()->user()->isAdmin() || (int) $article->user_id === (int) auth()->id(), 403);
        $disk = Storage::disk($article->pdfDisk());
        abort_unless($article->pdf_file && $disk->exists($article->pdf_file), 404);

        return $disk->download($article->pdf_file, null, ['Content-Type' => 'application/pdf', 'Cache-Control' => 'private, no-store']);
    }

    private function authorizeEdit(Article $article): void
    {
        abort_unless(auth()->user()->isAdmin() || (!$article->is_active && (int) $article->user_id === (int) auth()->id()), 403);
    }

    protected function validateArticle(Request $request, ?Article $article = null)
    {
        $data = $request->validate([
            'title' => 'required|string|max:255',
            'excerpt' => 'nullable|string|max:500',
            'content' => 'nullable|string',
            'pdf_file' => 'nullable|file|mimes:pdf|max:10240',
            'pdf_url' => 'nullable|url:http,https|max:500',
            'article_category' => ['required', Rule::in(array_keys(Article::categoryOptions()))],
            'order' => 'nullable|integer|min:0',
        ]);

        if (empty($data['content']) && empty($data['pdf_url']) && !$request->hasFile('pdf_file') && !$article?->pdf_file) {
            throw ValidationException::withMessages([
                'content' => 'Isi artikel atau file/link PDF wajib diisi.',
            ]);
        }

        if ($request->hasFile('pdf_file')) {
            $data['pdf_url'] = null;
        }

        return $data;
    }
}

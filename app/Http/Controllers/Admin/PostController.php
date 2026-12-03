<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Post;
use App\PostCategory;
use App\PostPhoto;
use App\Support\ActivityLogger;
use App\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;

class PostController extends Controller
{
    public function index(Request $request)
    {
        return $this->renderIndex($request);
    }

    public function newsIndex(Request $request)
    {
        return $this->renderIndex($request, 'berita');
    }

    public function announcementIndex(Request $request)
    {
        return $this->renderIndex($request, 'pengumuman');
    }

    public function create()
    {
        return $this->renderCreate();
    }

    public function createNews()
    {
        return $this->renderCreate('berita');
    }

    public function createAnnouncement()
    {
        return $this->renderCreate('pengumuman');
    }

    public function store(Request $request)
    {
        return $this->persistStore($request);
    }

    public function storeNews(Request $request)
    {
        return $this->persistStore($request, 'berita');
    }

    public function storeAnnouncement(Request $request)
    {
        return $this->persistStore($request, 'pengumuman');
    }

    public function edit(Post $post)
    {
        return $this->renderEdit($post);
    }

    public function editNews(Post $post)
    {
        return $this->renderEdit($post, 'berita');
    }

    public function editAnnouncement(Post $post)
    {
        return $this->renderEdit($post, 'pengumuman');
    }

    public function update(Request $request, Post $post)
    {
        return $this->persistUpdate($request, $post);
    }

    public function updateNews(Request $request, Post $post)
    {
        return $this->persistUpdate($request, $post, 'berita');
    }

    public function updateAnnouncement(Request $request, Post $post)
    {
        return $this->persistUpdate($request, $post, 'pengumuman');
    }

    public function destroy(Post $post)
    {
        return $this->performDestroy($post);
    }

    public function destroyNews(Post $post)
    {
        return $this->performDestroy($post, 'berita');
    }

    public function destroyAnnouncement(Post $post)
    {
        return $this->performDestroy($post, 'pengumuman');
    }

    public function destroyPhoto($id)
    {
        $photo = PostPhoto::with('post')->findOrFail($id);
        $this->authorizePostAccess($photo->post);

        if (!$photo->wordpress_path && $photo->image) {
            Storage::disk('public')->delete($photo->image);
        }
        $photo->delete();

        return back()->with('success', 'Foto dokumentasi berhasil dihapus.');
    }

    protected function renderIndex(Request $request, $fixedCategory = null)
    {
        $fixedCategory = $this->resolveContextCategory($fixedCategory);
        $query = Post::with(['user', 'postCategory'])->latest();

        if (!auth()->user()->isAdmin()) {
            $query->ownedBy(auth()->user());
        }

        if ($fixedCategory) {
            $query->where('category', $fixedCategory);
        } elseif ($request->category) {
            $query->where('category', $request->category);
        }

        if ($fixedCategory !== 'pengumuman' && $request->post_category_id) {
            $query->where('post_category_id', $request->post_category_id);
        }

        if ($fixedCategory !== 'pengumuman' && $request->news_scope) {
            $query->newsScope($request->news_scope);
        }

        if ($fixedCategory !== 'berita' && $request->announcement_category) {
            $query->announcementCategory($request->announcement_category);
        }

        if ($request->workflow_status) {
            $query->workflowStatus($request->workflow_status);
        }

        if (auth()->user()->isSatkerOnly()) {
            $query->berita()->newsScope(Post::NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT);
        } elseif (!auth()->user()->isAdmin() && !auth()->user()->isAuthorSatker()) {
            $query->where(fn ($post) => $post->whereNull('news_scope')->orWhere('news_scope', Post::NEWS_SCOPE_TERKINI));
        }

        $posts = $query->paginate(15);
        $postCategories = PostCategory::active()->orderBy('order')->orderBy('name')->get();
        $viewData = $this->buildViewData($fixedCategory);
        $viewData['pageTitle'] = $viewData['pageHeading'];

        return view('admin.posts.index', array_merge($viewData, compact('posts', 'postCategories')));
    }

    protected function renderCreate($fixedCategory = null)
    {
        $fixedCategory = $this->resolveContextCategory($fixedCategory);
        $postCategories = PostCategory::active()->orderBy('order')->orderBy('name')->get();
        $viewData = $this->buildViewData($fixedCategory, null);

        return view('admin.posts.create', array_merge($viewData, compact('postCategories')));
    }

    protected function renderEdit(Post $post, $fixedCategory = null)
    {
        $fixedCategory = $this->resolveContextCategory($fixedCategory);
        $this->authorizePostAccess($post);
        $this->ensureCategoryMatchesContext($post, $fixedCategory);

        $post->load(['photos', 'user']);
        $postCategories = PostCategory::orderBy('is_active', 'desc')->orderBy('order')->orderBy('name')->get();
        $viewData = $this->buildViewData($fixedCategory ?: $post->category, $post);

        return view('admin.posts.edit', array_merge($viewData, compact('post', 'postCategories')));
    }

    protected function persistStore(Request $request, $fixedCategory = null)
    {
        $fixedCategory = $this->resolveContextCategory($fixedCategory);
        $category = $this->resolveIncomingCategory($request, $fixedCategory);
        $validated = $this->validatePostRequest($request, $category);
        $newsScope = $category === 'berita' ? $this->resolveNewsScope($validated) : null;

        $data = [
            'title' => $validated['title'],
            'slug' => Post::generateUniqueSlug($validated['title']),
            'content' => $validated['content'] ?? null,
            'excerpt' => Post::sanitizeExcerpt($validated['content'] ?? '', 200),
            'category' => $category,
            'post_category_id' => $category === 'berita' ? ($validated['post_category_id'] ?? null) : null,
            'news_scope' => $newsScope,
            ...$this->satkerAttributes($request->user(), $validated, $newsScope),
            'announcement_category' => $category === 'pengumuman' ? ($validated['announcement_category'] ?? null) : null,
            'workflow_status' => $this->resolveWorkflowStatus($request),
            'is_published' => false,
            'user_id' => auth()->id(),
        ];

        $data = $this->applyPublicationState($data);

        if ($request->hasFile('image')) {
            $data['image'] = $request->file('image')->store('posts', 'public');
        }

        $post = Post::create($data);
        $this->storeDocumentationFiles($request, $post);
        ActivityLogger::record('post.created', $post, 'Menambahkan ' . $category . ' baru.', [
            'workflow_status' => $post->workflow_status,
            'category' => $post->category,
        ]);

        return redirect()->route($this->successRedirectRouteName($fixedCategory, $category))->with('success', ucfirst($category) . ' berhasil ditambahkan.');
    }

    protected function persistUpdate(Request $request, Post $post, $fixedCategory = null)
    {
        $fixedCategory = $this->resolveContextCategory($fixedCategory);
        $this->authorizePostAccess($post);
        $this->ensureCategoryMatchesContext($post, $fixedCategory);

        $category = $this->resolveIncomingCategory($request, $fixedCategory ?: $post->category);
        $validated = $this->validatePostRequest($request, $category, $post);
        $newsScope = $category === 'berita' ? $this->resolveNewsScope($validated, $post) : null;

        $data = [
            'title' => $validated['title'],
            'slug' => $validated['title'] === $post->title ? $post->slug : Post::generateUniqueSlug($validated['title'], $post->id),
            'content' => $validated['content'] ?? null,
            'excerpt' => Post::sanitizeExcerpt($validated['content'] ?? '', 200),
            'category' => $category,
            'post_category_id' => $category === 'berita' ? ($validated['post_category_id'] ?? null) : null,
            'news_scope' => $newsScope,
            ...$this->satkerAttributes($request->user(), $validated, $newsScope, $post),
            'announcement_category' => $category === 'pengumuman' ? ($validated['announcement_category'] ?? null) : null,
            'workflow_status' => $this->resolveWorkflowStatus($request, $post),
        ];

        $data = $this->applyPublicationState($data, $post);

        if ($request->hasFile('image')) {
            if ($post->image) {
                Storage::disk('public')->delete($post->image);
            }
            $data['image'] = $request->file('image')->store('posts', 'public');
        }

        $post->update($data);
        $this->storeDocumentationFiles($request, $post);
        ActivityLogger::record('post.updated', $post, 'Memperbarui ' . $category . '.', [
            'workflow_status' => $post->workflow_status,
            'category' => $post->category,
        ]);

        return redirect()->route($this->successRedirectRouteName($fixedCategory, $category))->with('success', ucfirst($category) . ' berhasil diperbarui.');
    }

    protected function performDestroy(Post $post, $fixedCategory = null)
    {
        $fixedCategory = $this->resolveContextCategory($fixedCategory);
        $this->authorizePostAccess($post);
        $this->ensureCategoryMatchesContext($post, $fixedCategory);

        foreach ($post->photos as $photo) {
            if (!$photo->wordpress_path && $photo->image) {
                Storage::disk('public')->delete($photo->image);
            }
        }

        if ($post->image) {
            Storage::disk('public')->delete($post->image);
        }

        $category = $post->category;

        $post->photos()->delete();
        $post->delete();
        ActivityLogger::record('post.deleted', null, 'Menghapus ' . $category . '.', [
            'title' => $post->title,
            'category' => $category,
        ]);

        return redirect()->route($this->successRedirectRouteName($fixedCategory, $category))->with('success', ucfirst($category) . ' berhasil dihapus.');
    }

    protected function validatePostRequest(Request $request, $category, ?Post $post = null)
    {
        $categoryRule = 'required|in:' . ($category ?: 'berita,pengumuman');
        $canChooseSatker = $request->user()->isSuperAdmin() && $category === 'berita'
            && ($request->input('news_scope') ?? $post?->news_scope) === Post::NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT;

        return $request->validate([
            'title' => 'required|string|max:255',
            'content' => 'nullable|string',
            'category' => $categoryRule,
            'post_category_id' => 'nullable|exists:post_categories,id',
            'news_scope' => 'nullable|in:' . implode(',', array_keys(Post::newsScopeOptions())),
            'satker_name' => ['nullable', 'string', Rule::requiredIf($canChooseSatker), Rule::prohibitedIf(!$canChooseSatker), Rule::in(User::satkerOptions())],
            'announcement_category' => 'nullable|required_if:category,pengumuman|in:' . implode(',', array_keys(Post::announcementCategoryOptions())),
            'workflow_status' => 'nullable|in:' . implode(',', array_keys(Post::workflowStatusOptions())),
            'image' => 'nullable|image|max:2048',
            'photos.*' => 'nullable|file|mimes:jpg,jpeg,png,gif,webp,pdf|max:10240',
            'captions.*' => 'nullable|string|max:255',
        ], [], ['satker_name' => 'satker']);
    }

    protected function storeDocumentationFiles(Request $request, Post $post)
    {
        if (!$request->hasFile('photos')) {
            return;
        }

        $existingCount = $post->photos()->count();

        foreach ($request->file('photos') as $index => $photo) {
            $path = $photo->store('post-photos', 'public');

            PostPhoto::create([
                'post_id' => $post->id,
                'image' => $path,
                'caption' => $request->captions[$index] ?? null,
                'order' => $existingCount + $index,
            ]);
        }
    }

    protected function resolveIncomingCategory(Request $request, $fixedCategory = null)
    {
        $category = $fixedCategory ?: $request->input('category');
        $request->merge(['category' => $category]);

        return $category;
    }

    protected function resolveContextCategory($fixedCategory = null)
    {
        if (auth()->user()->isSatkerOnly()) {
            if ($fixedCategory === 'pengumuman') {
                abort(403);
            }

            return 'berita';
        }

        return $fixedCategory;
    }

    protected function resolveNewsScope(array $validated, Post $post = null)
    {
        $user = auth()->user();
        if ($user->isSatkerOnly()) {
            return Post::NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT;
        }

        $scope = $validated['news_scope'] ?? optional($post)->news_scope ?? Post::NEWS_SCOPE_TERKINI;
        abort_if($scope === Post::NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT && !$user->isAdmin() && !$user->isAuthorSatker(), 403);

        return $scope;
    }

    private function satkerAttributes(User $editor, array $validated, ?string $scope, ?Post $post = null): array
    {
        if ($scope !== Post::NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT) {
            return $post?->satker_name !== null ? ['satker_name' => null] : [];
        }

        if ($editor->isSuperAdmin()) {
            if (!Schema::hasColumn('posts', 'satker_name')) {
                throw ValidationException::withMessages([
                    'satker_name' => 'Database belum siap menyimpan pilihan satker. Jalankan migrasi 2026_12_03_000002_add_satker_name_to_posts, lalu coba lagi.',
                ]);
            }

            return ['satker_name' => $validated['satker_name']];
        }

        if ($post?->satker_name !== null) {
            return [];
        }

        $author = $post ? $post->user : $editor;

        return $author?->isAuthorSatker() && $author->satker_name && Schema::hasColumn('posts', 'satker_name')
            ? ['satker_name' => $author->satker_name]
            : [];
    }

    protected function ensureCategoryMatchesContext(Post $post, $fixedCategory = null)
    {
        if ($fixedCategory && $post->category !== $fixedCategory) {
            abort(404);
        }

        if (auth()->user()->isSatkerOnly() && $post->news_scope !== Post::NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT) {
            abort(403);
        }
    }

    protected function buildViewData($fixedCategory = null, Post $post = null)
    {
        $category = $fixedCategory ?: optional($post)->category;
        $workflowStatusOptions = auth()->user()->isAdmin()
            ? Post::workflowStatusOptions()
            : [
                Post::STATUS_DRAFT => Post::workflowStatusOptions()[Post::STATUS_DRAFT],
                Post::STATUS_REVIEW => Post::workflowStatusOptions()[Post::STATUS_REVIEW],
            ];

        if ($category === 'berita') {
            return [
                'pageTitle' => $post ? 'Edit Berita' : 'Tambah Berita',
                'pageHeading' => $post ? 'Edit Berita' : 'Daftar Berita',
                'formHeading' => $post ? 'Edit: ' . Str::limit($post->title, 50) : (auth()->user()->isSatkerOnly() ? 'Tambah Berita Peradilan Agama Papua Barat' : 'Tambah Berita Baru'),
                'createLabel' => 'Tambah Berita',
                'itemLabel' => 'berita',
                'fixedCategory' => 'berita',
                'lockedNewsScope' => $this->lockedNewsScope(),
                'indexRoute' => route('admin.berita.index'),
                'createRoute' => route('admin.berita.create'),
                'storeRoute' => route('admin.berita.store'),
                'backRoute' => route('admin.berita.index'),
                'showCategoryFilter' => false,
                'showNewsCategoryFilter' => true,
                'showNewsScopeFilter' => $this->lockedNewsScope() === null,
                'showAnnouncementCategoryFilter' => false,
                'showWorkflowStatusFilter' => true,
                'workflowStatusOptions' => $workflowStatusOptions,
            ];
        }

        if ($category === 'pengumuman') {
            return [
                'pageTitle' => $post ? 'Edit Pengumuman' : 'Tambah Pengumuman',
                'pageHeading' => $post ? 'Edit Pengumuman' : 'Daftar Pengumuman',
                'formHeading' => $post ? 'Edit: ' . Str::limit($post->title, 50) : 'Tambah Pengumuman Baru',
                'createLabel' => 'Tambah Pengumuman',
                'itemLabel' => 'pengumuman',
                'fixedCategory' => 'pengumuman',
                'lockedNewsScope' => null,
                'indexRoute' => route('admin.pengumuman.index'),
                'createRoute' => route('admin.pengumuman.create'),
                'storeRoute' => route('admin.pengumuman.store'),
                'backRoute' => route('admin.pengumuman.index'),
                'showCategoryFilter' => false,
                'showNewsCategoryFilter' => false,
                'showNewsScopeFilter' => false,
                'showAnnouncementCategoryFilter' => true,
                'showWorkflowStatusFilter' => true,
                'workflowStatusOptions' => $workflowStatusOptions,
            ];
        }

        return [
            'pageTitle' => $post ? 'Edit Post' : 'Tambah Post',
            'pageHeading' => $post ? 'Edit: ' . Str::limit($post->title, 50) : 'Daftar Post',
            'formHeading' => $post ? 'Edit: ' . Str::limit($post->title, 50) : 'Tambah Post Baru',
            'createLabel' => 'Tambah Post',
            'itemLabel' => 'post',
            'fixedCategory' => null,
            'lockedNewsScope' => $this->lockedNewsScope(),
            'indexRoute' => route('admin.posts.index'),
            'createRoute' => route('admin.posts.create'),
            'storeRoute' => route('admin.posts.store'),
            'backRoute' => route('admin.posts.index'),
            'showCategoryFilter' => true,
            'showNewsCategoryFilter' => true,
            'showNewsScopeFilter' => !auth()->user()->isAuthorSatker(),
            'showAnnouncementCategoryFilter' => true,
            'showWorkflowStatusFilter' => true,
            'workflowStatusOptions' => $workflowStatusOptions,
        ];
    }

    private function lockedNewsScope(): ?string
    {
        $user = auth()->user();
        if ($user->isSatkerOnly()) {
            return Post::NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT;
        }

        return !$user->isAdmin() && !$user->isAuthorSatker() ? Post::NEWS_SCOPE_TERKINI : null;
    }

    protected function indexRouteName($category)
    {
        if ($category === 'berita') {
            return 'admin.berita.index';
        }

        if ($category === 'pengumuman') {
            return 'admin.pengumuman.index';
        }

        return 'admin.posts.index';
    }

    protected function successRedirectRouteName($fixedCategory, $category)
    {
        if ($fixedCategory) {
            return $this->indexRouteName($fixedCategory);
        }

        return 'admin.posts.index';
    }

    protected function authorizePostAccess(Post $post)
    {
        abort_unless($post->canBeManagedBy(auth()->user()), 403);
    }

    protected function resolveWorkflowStatus(Request $request, Post $post = null)
    {
        $requestedStatus = $request->input('workflow_status');
        $legacyPublished = $request->boolean('is_published');

        if (auth()->user()->isAdmin()) {
            if ($requestedStatus) {
                return $requestedStatus;
            }

            if ($legacyPublished) {
                return Post::STATUS_PUBLISHED;
            }

            return optional($post)->workflow_status ?: (optional($post)->is_published ? Post::STATUS_PUBLISHED : Post::STATUS_DRAFT);
        }

        if ($requestedStatus === Post::STATUS_REVIEW) {
            return Post::STATUS_REVIEW;
        }

        return Post::STATUS_DRAFT;
    }

    protected function applyPublicationState(array $data, Post $post = null)
    {
        $status = $data['workflow_status'] ?? optional($post)->workflow_status ?? Post::STATUS_DRAFT;
        $data['is_published'] = $status === Post::STATUS_PUBLISHED;

        if ($status === Post::STATUS_PUBLISHED) {
            $data['published_at'] = optional($post)->published_at ?: now();
        } else {
            $data['published_at'] = null;
        }

        return $data;
    }
}

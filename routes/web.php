<?php

use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\Auth;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
*/

Auth::routes(['register' => false]);
Route::get('admin-verifikasi', 'Auth\AdminMfaController@show')->middleware('auth')->name('admin-mfa.show');
Route::post('admin-verifikasi', 'Auth\AdminMfaController@verify')
    ->middleware(['auth', 'throttle:5,1'])->name('admin-mfa.verify');

// Admin Routes
Route::prefix('admin')->middleware(['auth', 'admin'])->name('admin.')->group(function () {
    Route::get('/', 'Admin\DashboardController@index')->name('dashboard');
    Route::get('akun/keamanan', 'Auth\AdminMfaController@settings')->name('security.index');
    Route::post('akun/keamanan', 'Auth\AdminMfaController@start')->middleware('throttle:5,1')->name('security.start');
    Route::post('akun/keamanan/konfirmasi', 'Auth\AdminMfaController@enable')->middleware('throttle:5,1')->name('security.enable');
    Route::resource('users', 'Admin\UserController')->except(['show'])->middleware('can:manage-users');
    Route::resource('articles', 'Admin\ArticleController')->except(['show'])->middleware('can:write-articles');
    Route::get('articles/{article}/pdf', 'Admin\ArticleController@download')->middleware('can:write-articles')->name('articles.pdf');
    Route::middleware('can:handle-service-requests')->group(function () {
        Route::resource('service-requests', 'Admin\ServiceRequestController')->only(['index', 'show', 'update']);
        Route::get('service-requests/{service_request}/attachment', 'Admin\ServiceRequestController@download')->name('service-requests.download');
    });
    Route::get('settings', 'Admin\SettingController@index')->middleware('can:manage-users')->name('settings.index');
    Route::post('settings', 'Admin\SettingController@update')->middleware('can:manage-users')->name('settings.update');

    Route::middleware('can:write-news')->group(function () {
    Route::prefix('berita')->name('berita.')->group(function () {
        Route::get('/', 'Admin\PostController@newsIndex')->name('index');
        Route::get('/create', 'Admin\PostController@createNews')->name('create');
        Route::post('/', 'Admin\PostController@storeNews')->name('store');
        Route::get('/{post}/edit', 'Admin\PostController@editNews')->name('edit');
        Route::put('/{post}', 'Admin\PostController@updateNews')->name('update');
        Route::delete('/{post}', 'Admin\PostController@destroyNews')->name('destroy');
    });
    Route::prefix('pengumuman')->name('pengumuman.')->group(function () {
        Route::get('/', 'Admin\PostController@announcementIndex')->name('index');
        Route::get('/create', 'Admin\PostController@createAnnouncement')->name('create');
        Route::post('/', 'Admin\PostController@storeAnnouncement')->name('store');
        Route::get('/{post}/edit', 'Admin\PostController@editAnnouncement')->name('edit');
        Route::put('/{post}', 'Admin\PostController@updateAnnouncement')->name('update');
        Route::delete('/{post}', 'Admin\PostController@destroyAnnouncement')->name('destroy');
    });
    Route::resource('posts', 'Admin\PostController')->except(['show']);
    Route::post('ckeditor/upload', 'Admin\CkeditorController@upload')->name('ckeditor.upload');
    Route::delete('posts/photo/{id}', 'Admin\PostController@destroyPhoto')->name('posts.photo.destroy');
    });

    // Admin-only routes
    Route::middleware('admin.only')->group(function () {
        Route::get('popup-beranda', 'Admin\HomePopupController@index')->name('home-popup.index');
        Route::put('popup-beranda', 'Admin\HomePopupController@update')->name('home-popup.update');
        Route::delete('popup-beranda', 'Admin\HomePopupController@destroy')->name('home-popup.destroy');
        Route::get('sinova', 'Admin\SinovaController@index')->name('sinova.index');
        Route::get('menu-navigasi', 'Admin\PageController@index')->name('navigation.index');
        Route::get('halaman-khusus/{slug}', 'Admin\PageController@managed')->name('pages.managed');
        Route::resource('pages', 'Admin\PageController')->except(['show']);
        Route::prefix('informasi-perkara/{type}')->where(['type' => 'hearings|statistics'])->name('court-information.')->group(function () {
            Route::get('/', 'Admin\CourtInformationController@index')->name('index');
            Route::get('/create', 'Admin\CourtInformationController@form')->name('create');
            Route::post('/', 'Admin\CourtInformationController@save')->name('store');
            Route::get('/{entry}/edit', 'Admin\CourtInformationController@form')->where('entry', '[0-9]+')->name('edit');
            Route::put('/{entry}', 'Admin\CourtInformationController@save')->where('entry', '[0-9]+')->name('update');
        });
        Route::resource('transparency-documents', 'Admin\TransparencyDocumentController')
            ->parameters(['transparency-documents' => 'transparencyDocument'])
            ->except(['show', 'destroy']);
        Route::get('jenis-dokumen', 'Admin\TransparencyDocumentController@types')->name('document-types.index');
        Route::post('transparency-documents/{transparencyDocument}/publish', 'Admin\TransparencyDocumentController@publish')
            ->name('transparency-documents.publish');
        Route::post('transparency-documents/{transparencyDocument}/unpublish', 'Admin\TransparencyDocumentController@unpublish')
            ->name('transparency-documents.unpublish');
        Route::get('transparency-documents/{transparencyDocument}/file', 'Admin\TransparencyDocumentController@download')
            ->name('transparency-documents.download');
        Route::resource('post-categories', 'Admin\PostCategoryController')->except(['show']);
        Route::resource('gallery-categories', 'Admin\GalleryCategoryController')->except(['show']);
        Route::resource('site-applications', 'Admin\SiteApplicationController')->except(['show']);
        Route::resource('floating-icons', 'Admin\FloatingIconController')->except(['show']);
        Route::resource('footer-links', 'Admin\FooterLinkController')->except(['show']);
        Route::resource('agendas', 'Admin\AgendaController')->except(['show']);
        Route::resource('integrity-zones', 'Admin\IntegrityZoneController')->except(['show']);
        Route::resource('sliders', 'Admin\SliderController')->except(['show']);
        Route::resource('surveys', 'Admin\SurveyController')->except(['show']);
        Route::resource('quicklinks', 'Admin\QuickLinkController')->except(['show']);
        Route::resource('galleries', 'Admin\GalleryController')->except(['show']);
    });
});

// Public Routes
$publicMediaPath = '(?:articles/pdfs|floating-icons|galleries|home-popups|integrity-zones|post-photos|posts|quicklinks|site-applications|sliders|uploads)/[A-Za-z0-9][A-Za-z0-9._-]*';
Route::get('/storage/{path}', 'PublicMediaController')
    ->where('path', $publicMediaPath)
    ->withoutMiddleware('web')->name('public-storage.file');
Route::get('/media-preview/{size}/{path}', 'PublicMediaController@preview')
    ->where('path', $publicMediaPath)->whereIn('size', \App\Support\HomeImage::SIZES)
    ->withoutMiddleware('web')->name('public-storage.preview');
Route::get('/wp-content/uploads/{path}', 'PublicMediaController@wordpress')
    ->where('path', '.+')->defaults('archive', 'main')->withoutMiddleware('web')->name('wordpress-uploads.file');
Route::get('/pengumuman/wp-content/uploads/{path}', 'PublicMediaController@wordpress')
    ->where('path', '.+')->defaults('archive', 'announcements')->withoutMiddleware('web');
Route::get('/', 'PublicController@index')->name('home');
Route::get('/agenda', 'PublicController@agendas')->name('agenda.index');
Route::get('/agenda/wordpress/{id}', 'PublicController@wordpressLeadershipDetail')->whereNumber('id')->name('agenda.wordpress.show');
Route::get('/jadwal-sidang-banding', 'CourtInformationController@hearings')->name('court-hearings.index');
Route::get('/statistik-perkara', 'CourtInformationController@statistics')->name('case-statistics.index');
Route::get('/direktori-putusan', 'CourtInformationController@verdicts')->name('court-verdicts.index');
Route::get('/e-court', 'CourtInformationController@ecourt')->name('court-ecourt.index');
Route::get('/hasil-survei-pelayanan', 'PublicController@surveyReports')->name('surveys.public');
Route::get('/berita', 'PublicController@berita')->name('berita.index');
Route::get('/pengumuman', 'PublicController@pengumuman')->name('pengumuman.index');
Route::get('/tinta-peradilan', 'PublicController@articles')->name('article.index');
Route::get('/layanan-publik', 'PublicController@serviceRequestForm')->name('service-request.form');
Route::post('/layanan-publik', 'PublicController@submitServiceRequest')->middleware('throttle:10,1')->name('service-request.submit');
Route::get('/foto-video', 'PublicController@galleries')->name('gallery.index');
Route::get('/artikel/{article}', 'PublicController@articleDetail')->name('article.detail');
Route::get('/artikel/{article}/pdf', 'PublicController@articlePdf')->name('article.pdf');
Route::get('/berita/{slug}', 'PublicController@postDetail')->name('post.detail');
Route::get('/pengumuman/{slug}', 'PublicController@postDetail')->name('pengumuman.detail');
Route::get('/halaman/{slug}', 'PublicController@page')->name('page.show');
Route::get('/dokumen-transparansi/{document}/file', 'PublicController@transparencyDocumentDownload')
    ->where('document', '[0-9]+')->name('transparency-documents.download');
Route::get('/cari', 'PublicController@search')->name('search');

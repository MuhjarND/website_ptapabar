<?php

namespace Tests\Feature;

use App\Page;
use App\Post;
use Tests\MigratesTestDatabase;
use Tests\TestCase;

class PublicReadingLayoutTest extends TestCase
{
    use MigratesTestDatabase;

    public function test_public_pages_use_the_reading_layout_but_home_and_news_scroll_normally(): void
    {
        $page = Page::create([
            'title' => 'Panduan Layanan', 'slug' => 'panduan-layanan',
            'menu_group' => 'informasi-umum', 'is_active' => true,
        ]);
        $post = Post::create([
            'title' => 'Rilis Pengadilan', 'slug' => 'rilis-pengadilan',
            'category' => 'berita', 'is_published' => true, 'workflow_status' => Post::STATUS_PUBLISHED,
        ]);

        $this->get(route('page.show', $page->slug))->assertOk()
            ->assertSee('public-scroll-shell', false)
            ->assertSee('href="#page-reading-pane"', false)
            ->assertSee('id="page-reading-pane" role="region" aria-labelledby="page-reading-title" tabindex="0"', false)
            ->assertSee('data-page-sidebar', false)
            ->assertSee('class="footer-disclosure"', false);

        $this->get(route('service-request.form'))->assertOk()
            ->assertSee('public-scroll-shell', false)
            ->assertDontSee('data-page-sidebar', false);

        foreach ([route('home'), route('berita.index'), route('post.detail', $post->slug)] as $url) {
            $this->get($url)->assertOk()
                ->assertDontSee('public-scroll-shell', false)
                ->assertDontSee('class="footer-disclosure"', false)
                ->assertSee('class="footer-bottom"', false);
        }
    }
}

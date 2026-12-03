<?php

namespace Tests\Feature;

use App\Page;
use App\Post;
use Tests\MigratesTestDatabase;
use Tests\TestCase;

class PublicReadingLayoutTest extends TestCase
{
    use MigratesTestDatabase;

    public function test_public_pages_use_sticky_navigation_with_the_regular_footer_but_home_and_news_are_unchanged(): void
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
            ->assertSee('data-sticky-header', false)
            ->assertSee('href="#page-reading-pane"', false)
            ->assertSee('id="page-reading-pane" role="region" aria-labelledby="page-reading-title" tabindex="-1"', false)
            ->assertSee('data-page-sidebar', false)
            ->assertSee('class="footer-bottom"', false);

        $this->get(route('service-request.form'))->assertOk()
            ->assertSee('data-sticky-header', false)
            ->assertDontSee('data-page-sidebar', false);

        foreach ([route('home'), route('berita.index'), route('post.detail', $post->slug)] as $url) {
            $this->get($url)->assertOk()
                ->assertDontSee('data-sticky-header', false)
                ->assertSee('class="footer-bottom"', false);
        }
    }
}

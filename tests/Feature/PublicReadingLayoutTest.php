<?php

namespace Tests\Feature;

use App\Page;
use App\Post;
use Tests\MigratesTestDatabase;
use Tests\TestCase;

class PublicReadingLayoutTest extends TestCase
{
    use MigratesTestDatabase;

    public function test_public_layout_exposes_a_named_accessibility_panel_before_navigation(): void
    {
        $this->get(route('home'))->assertOk()
            ->assertSeeInOrder(['class="skip-link"', 'id="tts-toggle"', 'id="site-navigation"'], false)
            ->assertSee('role="dialog" aria-labelledby="tts-title" hidden', false)
            ->assertSee('data-accessibility-mode="contrast"', false)
            ->assertSee('<option value="200">200%</option>', false)
            ->assertSee('id="tts-play"', false)
            ->assertSee('id="tts-selection"', false);
    }

    public function test_standalone_simtepa_profile_link_is_embedded_but_other_content_stays_inline(): void
    {
        $profile = 'https://simtepa.mahkamahagung.go.id/share/profil_ketua/html/0123456789abcdef0123456789abcdef';
        $other = 'https://example.test/share/profil_ketua/html/0123456789abcdef0123456789abcdef';
        $page = Page::create([
            'title' => 'Profil Ketua', 'slug' => 'profil-ketua', 'is_active' => true,
            'content' => '<h2>Profil Pengadilan</h2><p><a href="' . $profile . '">Profil Ketua</a></p>'
                . '<p>Lihat juga <a href="' . $profile . '">profil ketua</a>.</p><p>' . $other . '</p>',
        ]);

        $response = $this->get(route('page.show', $page->slug))->assertOk()
            ->assertSee('<h2>Profil Pengadilan</h2>', false)
            ->assertSee('<iframe src="' . $profile . '"', false)
            ->assertSee('referrerpolicy="no-referrer" sandbox', false)
            ->assertDontSee('Buka profil di SIMTEPA')
            ->assertSee('<p>Lihat juga <a href="' . $profile . '">profil ketua</a>.</p>', false)
            ->assertDontSee('<iframe src="' . $other . '"', false);
        $this->assertSame(1, substr_count($response->getContent(), '<iframe src="' . $profile . '"'));

        $page->update(['content' => '<p>' . $profile . '</p>']);
        $this->get(route('page.show', $page->slug))->assertOk()->assertSee('<iframe src="' . $profile . '"', false);
    }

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

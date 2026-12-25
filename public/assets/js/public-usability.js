(function () {
    var nav = document.getElementById('site-navigation');
    var menu = document.querySelector('[data-mobile-nav]');
    var groups = Array.from(document.querySelectorAll('.site-nav-group'));
    var toggle = document.getElementById('tts-toggle');
    var panel = document.getElementById('tts-panel');
    var close = document.getElementById('tts-close');
    var modes = panel.querySelectorAll('[data-accessibility-mode]');
    var textSize = document.getElementById('accessibility-text-size');
    var sidebar = document.querySelector('[data-page-sidebar]');
    var stickyHeader = document.querySelector('[data-sticky-header]');

    if (stickyHeader && 'ResizeObserver' in window) {
        new ResizeObserver(function () {
            document.body.style.setProperty('--public-header-height', stickyHeader.offsetHeight + 'px');
        }).observe(stickyHeader);
    }

    if (sidebar) {
        var desktop = window.matchMedia('(min-width: 993px)');
        sidebar.open = desktop.matches;
        desktop.addEventListener('change', function (event) { sidebar.open = event.matches; });
    }

    function closeGroups(except) {
        groups.forEach(function (group) {
            if (group !== except) group.open = false;
        });
    }

    menu.addEventListener('click', function () {
        var open = nav.classList.toggle('open');
        menu.setAttribute('aria-expanded', String(open));
        if (!open) closeGroups();
    });
    groups.forEach(function (group) {
        group.addEventListener('toggle', function () {
            if (group.open) closeGroups(group);
        });
    });
    document.addEventListener('click', function (event) {
        if (!event.target.closest('.navbar')) closeGroups();
    });

    function setPanel(open) {
        panel.hidden = !open;
        toggle.setAttribute('aria-expanded', String(open));
        (open ? close : toggle).focus();
    }
    toggle.addEventListener('click', function () {
        setPanel(toggle.getAttribute('aria-expanded') !== 'true');
    });
    close.addEventListener('click', function () { setPanel(false); });
    document.addEventListener('keydown', function (event) {
        if (event.key !== 'Escape') return;
        if (panel.contains(document.activeElement)) {
            close.click();
            return;
        }
        var expanded = document.activeElement.closest('.site-nav-group[open]');
        if (expanded) {
            expanded.open = false;
            expanded.querySelector('summary').focus();
        } else if (nav.classList.contains('open') && nav.contains(document.activeElement)) {
            menu.click();
            menu.focus();
        }
    });

    function preferences(name, value) {
        try {
            if (value === undefined) return localStorage.getItem(name);
            localStorage.setItem(name, value);
        } catch (error) {
            // The controls still work if the browser disables storage.
        }
    }
    function setMode(button, enabled) {
        var mode = button.dataset.accessibilityMode;
        document.body.classList.toggle(mode === 'contrast' ? 'public-high-contrast' : 'public-a11y-' + mode, enabled);
        button.setAttribute('aria-pressed', String(enabled));
    }
    function setTextSize(size) {
        if (!Array.from(textSize.options).some(function (option) { return option.value === size; })) size = '100';
        textSize.value = size;
        document.body.dataset.textSize = size;
    }
    modes.forEach(function (button) {
        var key = 'pta-' + button.dataset.accessibilityMode;
        setMode(button, preferences(key) === 'true');
        button.addEventListener('click', function () {
            var enabled = button.getAttribute('aria-pressed') !== 'true';
            setMode(button, enabled);
            preferences(key, String(enabled));
        });
    });
    textSize.addEventListener('change', function () {
        setTextSize(textSize.value);
        preferences('pta-text-size', textSize.value);
    });
    setTextSize(preferences('pta-text-size'));
    panel.querySelector('[data-accessibility-reset]').addEventListener('click', function () {
        modes.forEach(function (button) {
            setMode(button, false);
            preferences('pta-' + button.dataset.accessibilityMode, 'false');
        });
        setTextSize('100');
        preferences('pta-text-size', '100');
        panel.querySelector('#tts-stop').click();
        var rate = panel.querySelector('#tts-rate');
        rate.value = '1';
        rate.dispatchEvent(new Event('input'));
    });
}());

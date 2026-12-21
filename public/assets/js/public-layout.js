document.addEventListener('DOMContentLoaded', function () {
    var observer = 'IntersectionObserver' in window ? createObserver() : null;
    document.querySelectorAll('.fade-up').forEach(function (el) {
        if (observer) observer.observe(el);
        else el.classList.add('visible');
    });
    initTextToSpeech();
    initFooterMap();
});

function initFooterMap() {
    var slot = document.querySelector('[data-map-slot]');
    if (!slot) return;
    var frame = slot.querySelector('iframe');
    var button = slot.querySelector('[data-map-open]');

    function loadMap(interactive) {
        frame.hidden = false;
        frame.src = frame.dataset.mapSrc;
        button.hidden = true;
        if (interactive) frame.focus();
    }

    button.addEventListener('click', function () { loadMap(true); }, { once: true });
    if (window.matchMedia('(max-width: 768px)').matches) {
        button.hidden = false;
    } else if ('IntersectionObserver' in window) {
        new IntersectionObserver(function (entries, observer) {
            if (!entries[0].isIntersecting) return;
            observer.disconnect();
            loadMap(false);
        }).observe(slot);
    } else {
        loadMap(false);
    }
}

function createObserver() {
    return new IntersectionObserver(function (entries, observer) {
        entries.forEach(function (entry) {
            if (entry.isIntersecting) {
                entry.target.classList.add('visible');
                observer.unobserve(entry.target);
            }
        });
    }, { threshold: 0.1 });
}

function initTextToSpeech() {
    var synth = window.speechSynthesis;
    var toggleBtn = document.getElementById('tts-toggle');
    var playBtn = document.getElementById('tts-play');
    var pauseBtn = document.getElementById('tts-pause');
    var stopBtn = document.getElementById('tts-stop');
    var autoBtn = document.getElementById('tts-auto');
    var selectionBtn = document.getElementById('tts-selection');
    var rateInput = document.getElementById('tts-rate');
    var rateVal = document.getElementById('tts-rate-val');
    var status = document.getElementById('tts-status');
    if (!status) return;
    if (!synth || !window.SpeechSynthesisUtterance) {
        document.querySelector('#tts-panel .tts-controls').hidden = true;
        status.textContent = 'Pembacaan suara tidak didukung oleh browser ini.';
        return;
    }

    var current = null;
    var auto = false;
    var hoverTimer, selectionTimer, lastWord;
    var selected = '';

    function updateStatus(message, talking) {
        status.textContent = message;
        pauseBtn.disabled = !current;
        pauseBtn.textContent = current && current.paused ? 'Lanjutkan' : 'Jeda';
        toggleBtn.classList.toggle('speaking', talking);
    }

    function cancelSpeech() {
        current = null;
        synth.cancel();
    }

    function speak(text, mode) {
        var chunks = text.match(/\S+(?:\s+\S+){0,19}/g);
        if (!chunks) return;
        cancelSpeech();
        if (synth.paused) synth.resume();
        var reading = current = {mode: mode, paused: false};
        var index = 0;

        function next() {
            if (current !== reading) return;
            if (index === chunks.length) {
                current = null;
                updateStatus(auto ? 'Baca otomatis aktif.' : 'Selesai membaca.', false);
                return;
            }
            var utterance = new SpeechSynthesisUtterance(chunks[index++]);
            utterance.lang = 'id-ID';
            utterance.rate = Number(rateInput.value);
            var voice = synth.getVoices().find(function (item) { return /^id(?:-|$)/i.test(item.lang); });
            if (voice) utterance.voice = voice;
            utterance.onend = next;
            utterance.onerror = function () {
                if (current !== reading) return;
                current = null;
                setAuto(false);
                updateStatus('Suara tidak dapat diputar. Coba Baca halaman atau periksa suara di perangkat.', false);
            };
            synth.speak(utterance);
        }

        updateStatus(mode === 'hover' ? 'Membaca kata.' : 'Sedang membaca...', true);
        next();
    }

    function isReadable(node) {
        var element = node && (node.nodeType === 1 ? node : node.parentElement);
        return element && element.closest('main, header, .topbar, .navbar, footer')
            && !element.closest('form, input, textarea, select, [contenteditable], [hidden], [aria-hidden="true"]');
    }

    function getSelectionText() {
        var selection = window.getSelection();
        return selection && !selection.isCollapsed && isReadable(selection.anchorNode) && isReadable(selection.focusNode)
            ? selection.toString().trim() : '';
    }

    function readWordAt(x, y) {
        if (getSelectionText() || (current && (current.mode !== 'hover' || current.paused))) return;
        var caret = document.caretPositionFromPoint?.(x, y) || document.caretRangeFromPoint?.(x, y);
        var node = caret && (caret.offsetNode || caret.startContainer);
        if (!node || node.nodeType !== 3 || !isReadable(node)) { lastWord = null; return; }
        var offset = caret.offset ?? caret.startOffset;
        var words = node.data.matchAll(/[\p{L}\p{N}\p{M}]+(?:[-'\u2019][\p{L}\p{N}\p{M}]+)*/gu);
        for (var word of words) {
            var end = word.index + word[0].length;
            if (word.index > offset) break;
            if (end < offset) continue;
            var range = document.createRange();
            range.setStart(node, word.index);
            range.setEnd(node, end);
            if (!Array.from(range.getClientRects()).some(function (rect) {
                return x >= rect.left && x <= rect.right && y >= rect.top && y <= rect.bottom;
            })) continue;
            if (!lastWord || lastWord.node !== node || lastWord.index !== word.index) {
                lastWord = {node: node, index: word.index};
                speak(word[0], 'hover');
            }
            return;
        }
        lastWord = null;
    }

    function onPointerMove(event) {
        clearTimeout(hoverTimer);
        if (event.pointerType === 'touch' || event.buttons || !isReadable(event.target)) {
            lastWord = null;
            return;
        }
        hoverTimer = setTimeout(function () { readWordAt(event.clientX, event.clientY); }, 380);
    }

    function setAuto(enabled) {
        auto = enabled;
        autoBtn.setAttribute('aria-pressed', String(enabled));
        if (enabled) {
            document.addEventListener('pointermove', onPointerMove, {passive: true});
        } else {
            document.removeEventListener('pointermove', onPointerMove);
            clearTimeout(hoverTimer);
            clearTimeout(selectionTimer);
            lastWord = null;
        }
    }

    function stop() {
        setAuto(false);
        cancelSpeech();
        updateStatus('Pembacaan dihentikan.', false);
    }

    document.addEventListener('selectionchange', function () {
        clearTimeout(selectionTimer);
        var text = getSelectionText();
        if (!text) return;
        selected = text;
        if (auto) selectionTimer = setTimeout(function () { speak(text, 'selection'); }, 450);
    });
    autoBtn.addEventListener('click', function () {
        if (auto) { stop(); return; }
        setAuto(true);
        speak('Baca otomatis aktif.', 'notice');
    });
    selectionBtn.addEventListener('click', function () {
        clearTimeout(selectionTimer);
        var text = getSelectionText() || selected;
        if (text) speak(text, 'selection');
        else status.textContent = 'Blok teks yang ingin dibaca terlebih dahulu.';
    });
    playBtn.addEventListener('click', function () {
        clearTimeout(selectionTimer);
        var main = document.getElementById('main-content');
        if (main && main.innerText.trim()) speak(main.innerText, 'page');
        else status.textContent = 'Tidak ada teks untuk dibaca.';
    });
    pauseBtn.addEventListener('click', function () {
        if (!current) return;
        current.paused = !current.paused;
        if (current.paused) {
            clearTimeout(selectionTimer);
            synth.pause();
        } else {
            synth.resume();
        }
        updateStatus(current.paused ? 'Pembacaan dijeda.' : 'Sedang membaca...', !current.paused);
    });
    stopBtn.addEventListener('click', stop);
    document.addEventListener('keydown', function (event) { if (event.key === 'Escape' && (auto || current)) stop(); });
    window.addEventListener('pagehide', stop);
    rateInput.addEventListener('input', function () { rateVal.textContent = this.value + 'x'; });
}

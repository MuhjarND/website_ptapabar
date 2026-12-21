import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { runInNewContext } from 'node:vm';
import { test } from 'node:test';

test('opt-in reads the hovered word or selection and stops on Escape', () => {
    const pageNode = { nodeType: 1, closest: selector => selector.startsWith('main') ? pageNode : null };
    const textNode = { nodeType: 3, data: 'Informasi pelayanan pengadilan', parentElement: pageNode };
    const nodes = new Map();
    const events = new Map();
    const queue = new Map();
    const spoken = [];
    let selection = '';
    let canceled = 0;
    let timer = 0;

    const document = {
        getElementById(id) {
            if (!nodes.has(id)) nodes.set(id, {
                value: '1',
                classList: { toggle() {} },
                addEventListener(type, fn) { this[type] = fn; },
                setAttribute(key, value) { this[key] = value; },
            });
            return nodes.get(id);
        },
        addEventListener(type, fn) { events.set(type, fn); },
        removeEventListener(type) { events.delete(type); },
        caretPositionFromPoint() { return { offsetNode: textNode, offset: 12 }; },
        createRange() {
            return { setStart() {}, setEnd() {}, getClientRects: () => [{ left: 0, right: 80, top: 0, bottom: 20 }] };
        },
    };
    const window = {
        SpeechSynthesisUtterance: class {},
        speechSynthesis: {
            cancel() { canceled++; },
            getVoices: () => [],
            speak(utterance) { spoken.push(utterance); },
        },
        addEventListener() {},
        getSelection: () => ({ isCollapsed: !selection, anchorNode: textNode, focusNode: textNode, toString: () => selection }),
    };
    function flush() {
        for (const [, fn] of queue) fn();
        queue.clear();
    }

    runInNewContext(readFileSync(new URL('../public/assets/js/public-layout.js', import.meta.url), 'utf8') + '\ninitTextToSpeech();', {
        document, window, SpeechSynthesisUtterance: class { constructor(text) { this.text = text; } },
        setTimeout(fn) { queue.set(++timer, fn); return timer; },
        clearTimeout(id) { queue.delete(id); },
    });
    assert.equal(events.has('pointermove'), false);
    document.getElementById('tts-auto').click();
    spoken.at(-1).onend();
    events.get('pointermove')({ target: pageNode, pointerType: 'mouse', buttons: 0, clientX: 20, clientY: 10 });
    flush();
    assert.equal(spoken.at(-1).text, 'pelayanan');

    selection = 'Informasi pelayanan';
    events.get('selectionchange')();
    flush();
    assert.equal(spoken.at(-1).text, selection);
    const beforeStop = canceled;
    events.get('keydown')({ key: 'Escape' });
    assert.equal(canceled, beforeStop + 1);
    assert.equal(events.has('pointermove'), false);
    assert.equal(document.getElementById('tts-auto')['aria-pressed'], 'false');
});

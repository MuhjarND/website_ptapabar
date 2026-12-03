import { readdirSync, readFileSync, writeFileSync } from 'node:fs';
import { createRequire } from 'node:module';

const require = createRequire(import.meta.url);
const subset = require(process.argv[2] || 'subset-font');
const { createFont, woff2 } = require(process.argv[3] || 'fonteditor-core');
const root = new URL('../', import.meta.url);
const vendor = new URL('public/assets/vendor/fontawesome-6.4.0/', root);
const icons = new Set();

function collect(url) {
    for (const entry of readdirSync(url, { withFileTypes: true })) {
        const child = new URL(entry.name + (entry.isDirectory() ? '/' : ''), url);
        if (entry.isDirectory()) collect(child);
        else if (/\.(?:js|php)$/.test(entry.name)) {
            for (const name of readFileSync(child, 'utf8').match(/\bfa-[a-z0-9-]+\b/g) || []) icons.add(name);
        }
    }
}

collect(new URL('resources/views/public/', root));
collect(new URL('public/assets/js/', root));
collect(new URL('app/Support/', root));
const css = readFileSync(new URL('css/all.min.css', vendor), 'utf8');
const codepoints = new Set();
for (const [, selectors, code] of css.matchAll(/((?:\.fa-[a-z0-9-]+:before,?)+)\{content:"\\([a-f0-9]+)"\}/g)) {
    if (selectors.match(/fa-[a-z0-9-]+/g).some(name => icons.has(name))) codepoints.add(parseInt(code, 16));
}
if (!codepoints.size) throw new Error('No Font Awesome icons found.');

await woff2.init();
for (const [style, weight] of [['solid', 900], ['regular', 400], ['brands', 400]]) {
    const source = readFileSync(new URL(`webfonts/fa-${style}-${weight}.woff2`, vendor));
    const font = createFont(await subset(source, String.fromCodePoint(...codepoints), { targetFormat: 'truetype' }), { type: 'ttf' });
    const name = `PTA ${style[0].toUpperCase()}${style.slice(1)}`;
    // The bundled OFL license reserves the original family name for unmodified fonts.
    Object.assign(font.get().name, {
        fontFamily: name, fullName: name, uniqueSubFamily: `${name} 1.0`,
        postScriptName: `PTA-${style}`, version: 'Version 1.0',
    });
    writeFileSync(new URL(`public/assets/fonts/pta-${style}-v1.woff2`, root),
        font.write({ type: 'woff2' }));
}

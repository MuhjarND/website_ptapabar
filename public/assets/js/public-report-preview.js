(() => {
    const dialog = document.querySelector('[data-report-dialog]');
    if (!dialog || typeof dialog.showModal !== 'function') return;

    const page = dialog.closest('.transparency-report-page');
    const title = dialog.querySelector('[data-report-dialog-title]');
    const frame = dialog.querySelector('iframe');
    const unavailable = dialog.querySelector('[data-report-no-preview]');
    const source = dialog.querySelector('[data-report-open]');
    const download = dialog.querySelector('[data-report-download-link]');
    let opener;

    page.addEventListener('click', (event) => {
        if (event.defaultPrevented || event.button !== 0 || event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
        const trigger = event.target.closest('a[data-report-preview], a[data-report-reference]');
        if (!trigger || dialog.open) return;
        const link = trigger.dataset.reportReference ? document.getElementById(trigger.dataset.reportReference) : trigger;
        if (!link?.hasAttribute('data-report-preview')) return;

        event.preventDefault();
        opener = trigger;
        title.textContent = link.dataset.reportTitle;
        source.href = link.href;
        source.textContent = link.dataset.reportSourceLabel;
        if (link.dataset.reportDownload) download.href = link.dataset.reportDownload;
        else download.removeAttribute('href');
        download.hidden = !link.dataset.reportDownload;

        const url = link.dataset.reportPreview;
        frame.title = 'Pratinjau ' + link.dataset.reportTitle;
        frame.hidden = !url;
        unavailable.hidden = Boolean(url);
        dialog.showModal();
        if (url) frame.src = url;
    });

    page.querySelectorAll('a[data-report-preview], a[data-report-reference]').forEach((link) => {
        link.setAttribute('aria-haspopup', 'dialog');
    });

    dialog.addEventListener('close', () => {
        frame.removeAttribute('src');
        frame.hidden = true;
        opener?.focus();
    });
})();

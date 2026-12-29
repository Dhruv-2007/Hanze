<#list page.fonts as font>
@font-face { font-family: "${font.family}"; font-weight: ${font.weight}; src: url(${font.url}); }
</#list>
@page { size: A4; margin: 16mm 14mm 20mm; @bottom-center { content: element(footer); } }
body { margin: 0; color: #1d2b26; font-family: ${page.fontFamily?no_esc}; font-size: 9.5pt; line-height: 1.45; }
h1, h2, h3, p { margin: 0; word-wrap: break-word; }
h1 { font-size: 21pt; line-height: 1.2; border-bottom: 2pt solid ${page.accent}; padding-bottom: 7pt; }
h2 { font-size: 13.5pt; line-height: 1.25; margin: 18pt 0 6pt; page-break-after: avoid; }
h3 { font-size: 10.5pt; margin: 13pt 0 4pt; page-break-after: avoid; }
.purpose { font-size: 11.5pt; margin-top: 7pt; }
.meta { font-size: 8pt; color: #56665f; margin: 5pt 0 12pt; }
.text { margin: 0 0 6pt; white-space: pre-wrap; }
.note { margin: 5pt 0 8pt; padding: 5pt 9pt; background: #f3f5f1; border-left: 2.5pt solid ${page.accent}; white-space: pre-wrap; }
.grid { margin: 0 0 11pt; }
h3 + p { page-break-after: avoid; }
.table-title { font-weight: 700; margin: 9pt 0 3pt; page-break-after: avoid; }
.table-file, .panel-label { font-size: 8pt; color: #56665f; margin: 3pt 0; page-break-after: avoid; }
.panel-label { margin-top: 7pt; }
.remark, .caption { font-size: 8pt; color: #56665f; margin-top: 3pt; }
.caption { font-size: 9pt; color: #1d2b26; }
table { table-layout: fixed; border-collapse: collapse; font-size: 8.5pt; line-height: 1.35; -fs-table-paginate: paginate; }
tr { page-break-inside: avoid; }
th, td { padding: 2.6pt 4pt; text-align: left; vertical-align: top; word-wrap: break-word; }
th { font-weight: 700; vertical-align: bottom; border-bottom: 1pt solid ${page.accent}; }
td { border-bottom: 0.5pt solid #dbe2dc; }
.groups th { text-align: center; border-bottom: 0.5pt solid ${page.accent}; }
.groups .no-group { border-bottom: none; }
th.number, td.number { text-align: right; }
td.rtl { text-align: right; }
.v { color: inherit; text-decoration: none; white-space: pre-wrap; }
.v.rtl { direction: rtl; unicode-bidi: embed; }
.v.absent { font-style: italic; color: #6d7a73; }
.unit { color: #56665f; }
.ref-column { text-align: right; font-size: 7pt; }
.ref { color: #56665f; text-decoration: none; font-size: 7pt; }
.graph { margin: 6pt 0 12pt; page-break-inside: avoid; }
.graph img { display: block; margin: 3pt 0; }
.page-break { page-break-after: always; }
.sources { margin-top: 22pt; border-top: 1pt solid ${page.accent}; font-size: 7.5pt; line-height: 1.4; }
.sources h2 { margin-top: 10pt; }
.legend { margin-bottom: 5pt; }
.index-title { font-weight: 700; margin: 8pt 0 2pt; page-break-after: avoid; }
.index-file { font-weight: 400; }
.entry { margin: 0 0 1.5pt 10pt; text-indent: -10pt; white-space: pre-wrap; }
.record { font-weight: 700; }
.sources ul { margin: 3pt 0; padding-left: 14pt; }
.sources li { word-wrap: break-word; }
<#if page.preview>
html { background: #f6f6f4; }
.preview { max-width: 794px; margin: 28px auto; padding: 56px 58px; min-height: 420px; background: #ffffff; border-radius: 6px; box-shadow: 0 0 0 1px rgba(0,0,0,.04), 0 12px 34px rgba(0,0,0,.05); }
.scroll { overflow-x: auto; }
.graph img { max-width: 100%; height: auto; }
.v { overflow-wrap: anywhere; }
a.v { text-decoration: underline dotted #9fb0a6; text-underline-offset: 3px; }
a.v:hover, a.ref:hover { background: #eef2ec; }
a:focus-visible { outline: 2px solid ${page.accent}; outline-offset: 1px; }
a.v:target, tr:target, .entry:target { background: #fdf0c8; scroll-margin: 80px; }
.source-panel { display: none; position: fixed; left: 0; right: 0; top: 0; max-height: 40vh; overflow-y: auto; padding: 12px 22px; background: #ffffff; border-bottom: 3px solid ${page.accent}; box-shadow: 0 4px 18px rgba(0,0,0,.14); }
.source-panel:target { display: block; }
.source-panel code { font-family: inherit; overflow-wrap: anywhere; white-space: pre-wrap; }
.source-panel .raw { font-weight: 700; }
.source-panel p { margin: 2px 0; }
.source-panel a { color: inherit; }
@media (max-width: 900px) { .preview { margin: 14px; padding: 34px 26px; } .scroll th { overflow-wrap: normal; } }
@media (max-width: 600px) { .preview { margin: 0; padding: 14px 12px; } .scroll table { min-width: 560px; } }
<#else>
.footer { position: running(footer); font-size: 7.5pt; color: #56665f; text-align: center; }
.page-number:before { content: counter(page); }
.page-count:before { content: counter(pages); }
</#if>

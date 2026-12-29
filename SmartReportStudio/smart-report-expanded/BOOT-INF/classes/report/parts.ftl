<#macro value v>
<#if v.panel != 0><a class="v ${v.style}" href="#v${v.panel}"<#if v.target> id="c${v.panel}"</#if>>${v.text}</a><#else><span class="v ${v.style}">${v.text}</span></#if><#if v.unit??> <span class="unit">${v.unit}</span></#if><#t>
</#macro>

<#macro reference r><a class="ref" href="#s${r.number}">${r.label}</a><#t></#macro>

<#macro element e>
<#switch e.kind()>
<#case "Heading">
<h${e.level}>${e.text}</h${e.level}>
<#break>
<#case "Text">
<p class="${e.note?then("note", "text")}"><#list e.fragments as f><#if f.value??><@value f.value/><#if f.reference??> <@reference f.reference/></#if><#else>${f.text}</#if></#list></p>
<#break>
<#case "Grid">
<@grid e/>
<#break>
<#case "Graph">
<@graph e/>
<#break>
<#case "Break">
<div class="page-break"></div>
<#break>
<#case "Section">
<i class="section-mark" data-section="${e.position()}"></i>
<#break>
</#switch>
</#macro>

<#macro grid g>
<div class="grid">
<#if g.title??><p class="table-title">${g.title}</p></#if>
<#if g.file??><p class="table-file">From ${g.file}</p></#if>
<#list g.panels as panel>
<#if panel.label??><p class="panel-label">${panel.label}</p></#if>
<div class="scroll">
<table style="width:${panel.width}">
<colgroup><#list panel.headers as h><col style="width:${h.width}"/></#list><col style="width:${panel.referenceWidth}"/></colgroup>
<thead>
<#if panel.groups?has_content><tr class="groups"><#list panel.groups as group><th colspan="${group.span}"<#if group.label == ""> class="no-group"</#if>>${group.label}</th></#list><th class="no-group"></th></tr></#if>
<tr><#list panel.headers as h><th<#if h.numeric> class="number"</#if>>${h.label}</th></#list><th class="ref-column">Source</th></tr>
</thead>
<tbody>
<#list panel.lines as line>
<tr<#if line.firstPanel> id="r${line.reference.number}"</#if>><#list line.values as v><td class="${panel.headers[v?index].numeric?then("number", v.style)}"><@value v/></td></#list><td class="ref-column"><@reference line.reference/></td></tr>
</#list>
</tbody>
</table>
</div>
</#list>
<#list g.notes as n><p class="remark">${n}</p></#list>
</div>
</#macro>

<#macro graph g>
<div class="graph">
<p class="table-title">${g.title}</p>
<#if g.image??><img src="${g.image}" width="${g.width}" height="${g.height}" alt="${g.alternativeText}"/>
<#else><p class="note">This graph is not shown. ${g.problem}</p></#if>
<#if g.caption??><p class="caption">${g.caption}</p></#if>
<#list g.notes as n><p class="remark">${n}</p></#list>
<#if g.references?has_content><p class="remark">Sources: <#list g.references as r><@reference r/><#sep>, </#sep></#list></p></#if>
</div>
</#macro>

<#macro sourcePanel p>
<div class="source-panel" id="v${p.number}"><p><b><#if p.file??>${p.file}<#else>Source</#if></b><#if p.side??> · ${p.side}</#if> · ${p.formatting}</p>
<#list p.origins as o><p><code>${o.pointer}</code> = <code class="raw">${o.raw}</code></p></#list>
<p><a href="#c${p.number}">Back to figure</a></p></div>
</#macro>

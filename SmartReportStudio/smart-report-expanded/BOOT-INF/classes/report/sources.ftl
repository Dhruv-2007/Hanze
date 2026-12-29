<div class="sources">
<h2>Sources</h2>
<p class="legend">Each entry gives the exact place of a record in its file (JSON Pointer), then its fields as they are written there. A field path continues the place of its record; "at" marks a value from another place.</p>
<#list page.files as file><p class="file"><#if page.files?size gt 1><b>${file.tag}</b> </#if>${file.name}</p></#list>
<#list page.index as section>
<p class="index-title">${section.title}<#if section.file??><span class="index-file"> · ${section.file}</span></#if></p>
<#list section.entries as entry>
<p class="entry" id="s${entry.number}"><b>S${entry.number}</b> <#if entry.record??><span class="record">${entry.record}</span><#if entry.values?has_content> · </#if></#if><#list entry.values as o>${o.pointer} = ${o.raw}<#sep> · </#sep></#list></p>
</#list>
</#list>
<h2>What this report covers</h2>
<p>${page.coverage.summary}</p>
<#if page.coverage.exclusions?has_content><ul><#list page.coverage.exclusions as e><li>${e}</li></#list></ul></#if>
</div>

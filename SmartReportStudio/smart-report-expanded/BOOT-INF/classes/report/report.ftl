<#import "parts.ftl" as parts>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head>
<meta charset="UTF-8"/>
<#if page.preview><meta name="viewport" content="width=device-width, initial-scale=1"/></#if>
<title>${page.title}</title>
<style>
<#include "style.ftl">
</style>
</head>
<body<#if page.preview> class="preview"</#if>>
<#if !page.preview>
<div class="footer"><span>${page.footerTitle} · Report ${page.reportId} · Page <span class="page-number"/> of <span class="page-count"/></span></div>
</#if>
<h1>${page.title}</h1>
<#if page.purpose??><p class="purpose">${page.purpose}</p></#if>
<p class="meta">Report ${page.reportId}<#if page.preview> · Click a figure to see where it came from</#if></p>
<#list page.elements as element>
<@parts.element element/>
</#list>
<#include "sources.ftl">
<#if page.preview>
<#list page.sourcePanels as panel>
<@parts.sourcePanel panel/>
</#list>
</#if>
</body>
</html>

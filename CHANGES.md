# Every change, in plain English

**Previous:** Smart Report Generator (`scratchtemplate2`) → **New:** Smart Report Studio (`SmartReportStudio-new-design`)

This is the readable version of [`diff/full.diff`](diff/full.diff). **Part 1** explains what changed in behaviour. **Part 2** lists every file in the diff.

## In 30 seconds

- **It is a rewrite.** Almost every file was either removed or newly added.
- **Gained:** any JSON, many files, comparing, a saved library, more chart types, more languages.
- **Lost:** cash flow charts, participant and interest-rate pickers, block editor, built-in examples, and (in the package) tests and source.
- **Check before switching:** old layouts and mappings need redoing, numbers are no longer rounded, and data is now saved to disk.

## Part 1: What changed

Jump to: [1. What the app is for](#1-what-the-app-is-for) · [2. Opening files](#2-opening-files) · [3. Understanding the data](#3-understanding-the-data) · [4. Building the report](#4-building-the-report) · [5. Charts](#5-charts) · [6. Comparing (new)](#6-comparing-new) · [7. Saving your work (new)](#7-saving-your-work-new) · [8. Preview and PDF](#8-preview-and-pdf) · [9. Privacy and security](#9-privacy-and-security) · [10. For developers](#10-for-developers)

### 1. What the app is for

It went from a report maker for a few known business models to a report maker for any JSON.

| Topic | Before | After |
|---|---|---|
| **Name** | Smart Report Generator | Smart Report Studio |
| **Input it understands** | VPP business case, HVAC model, Ecosphere cash flow results, participant series, mapped tables; unfamiliar files only if it can find numbers | Any valid JSON, including files that are only text |
| **Way of working** | Three steps: Your file → Report setup → Your report | A library of saved work, then one editor |
| **Calculations** | Presents supplied values only | Same principle: presents supplied values only |

<sub>Code: previous `Inputs.java`, `*Adapter.java` · new `discovery/`, `mapping/`</sub>

### 2. Opening files

Much bigger limits, several files at once, and no built-in knowledge of file types.

| Topic | Before | After |
|---|---|---|
| **Files per report** | One JSON, or one ZIP of results | Up to 200 JSON files, loose or zipped |
| **Size** | 2 MB upload; inside a ZIP 2 MB per file, 20 MB total, 300 files | 20 MB per file, 50 MB together |
| **ZIP files** | Reads `index.json` catalogues; you pick **one** result | Reads all JSON files; follows file names that refer to each other; you pick which files to include |
| **Bad ZIP entries** | Limits on count and size | Also refuses unsafe paths, encrypted files and duplicate names; nested ZIPs and non-JSON files are listed, not opened |
| **Strictness** | Refuses duplicate keys and trailing content; 80 levels deep | Also refuses both; 100 levels, 500,000 values; readable error with line and hint |
| **Text encoding** | UTF-8 | UTF-8, also UTF-16 with a byte-order mark |
| **Traceability ID** | Source path | File ID, SHA-256 and JSON Pointer |

<sub>Code: previous `Inputs`, `ResultArchive` · new `source/`, `json/`</sub>

### 3. Understanding the data

Fixed readers for known formats were replaced by one general structure reader. This is the biggest change.

| Topic | Before | After |
|---|---|---|
| **Recognising files** | Looks for a signature (`schema`, `@type`, `reporting`) and uses a matching reader | No signatures. Finds lists, single values, grids, nested records |
| **Guessing meaning** | `AutoPlanner` picks participant, period, measures and units | Picks ID, name, time and figure columns; suggests links between groups |
| **Empty values** | Shows a reason instead of 0 | Separate states: Missing, null, Empty text, Empty list, Empty object, Withheld, Not comparable, Not supplied |
| **Number display** | Up to 2 decimals, rounded half up | Supplied digits are kept, with thousands separators; fractions can be shown as % |
| **Uncertainty** | Notes on how the file was read | Per-group "Please check" notes |
| **Correcting it** | Field mapping screen (`srg-map/1`) | **Data** view (`smart-report-mapping` v1): rename, include, units, roles, combine groups |

> **Watch out:** because rounding is gone, the same number can look different in the two versions.

<sub>Code: previous `RecordDiscovery`, `AutoPlanner`, `MappedAdapter` · new `discovery/`, `mapping/`</sub>

### 4. Building the report

The block-stacking editor became a section list with side panels, and layouts got a richer text format.

| Topic | Before | After |
|---|---|---|
| **Editor** | Scratch-style blocks or a List view; Split and Join tables | Section list: add, delete, duplicate, reorder; panels for style, data, chart |
| **Start** | "Make my report now" or "Pick the sections" | Report appears at once |
| **Named sections** | `{{> actors}}`, `{{> npv}}`, `{{> cash}}`, `{{> trend}}` … | `{{> table GROUP}}`, `{{> chart …}}`, `{{> comparison}}`, `{{> note}}`, `{{> pagebreak}}` |
| **Settings** | `!layout 2`, `!visual id {json}` | `!font`, `!accent`, `!numbers`, `!purpose` |
| **Layout limits** | 16 KB, 120 lines, 40 tables, 6 charts | 500,000 characters, 5,000 lines, 40 charts |
| **Unknown block** | Error | Kept as "unbound" with a warning |
| **Style** | Fixed green design | Font (sans, serif, mono) and accent colour |
| **Undo / Redo** | Yes | Yes |
| **Size guard** | HTML over 1.2 MB refused | Over 30,000 table cells refused, naming the largest sections |

<sub>Code: previous `ReportTemplate`, `Renderer`, `blocks/*.ftlh` · new `design/`, `document/`, `report/*.ftl`</sub>

### 5. Charts

Five special cash flow charts went away; a general set of nine types came in.

| Topic | Before | After |
|---|---|---|
| **Types** | Line, grouped bars, bars, timeline, value diagram | Bars, grouped bars, line, step, band, scatter, profile, timeline, network |
| **Cash flow** | Running balance with payback dates; revenue/expenses/net cash; NPV by rate with IRR; timeline; NPV compared | **No dedicated versions** |
| **Suggestions** | Server lists what the layout allows | Suggests charts and states the reason; explains why one cannot be drawn |
| **Mixed units** | Grouped by measure | Refuses to put different units on one axis |
| **Extras** | Sparklines | Markers from other records, numbered keys, line styles and patterns, alternative text |

<sub>Code: previous `Visuals`, `CashCharts`, `CashChart`, `Chart` · new `chart/`</sub>

### 6. Comparing (new)

You can now put two sets of records side by side.

| Topic | Before | After |
|---|---|---|
| **Compare view** | Only the NPV-compared chart across ZIP results | Any two groups or filtered subsets |
| **Matching** | – | By key columns, by hand, or not aligned |
| **Differences** | – | Shown only if your file contains them; you say which field and direction |
| **Problems** | – | Lists unmatched, repeated-key, withheld and unit-mismatch records instead of guessing |
| **Swap sides** | – | Yes; a one-direction change disappears |

<sub>Code: previous `ResultArchive` · new `comparison/`</sub>

### 7. Saving your work (new)

Work is now kept on your computer automatically.

| Topic | Before | After |
|---|---|---|
| **Where** | Nothing saved; download a `.srg` | `SmartReportStudio` folder in your home folder |
| **What** | Layout only | Reports with copies of the data files, plus templates, thumbnails |
| **Organising** | – | Search, All / Draft / Complete, tiles or list, duplicate, delete |
| **In memory** | Reports: 15 min, 48 items, 32 MB | Sessions: 2 h, 6 items. Reports: 1 h, 12 items |

> **Privacy note:** the new version writes your data to disk, unencrypted. The previous one did not keep it.

<sub>Code: previous `ReportStore` · new `library/`, `storage/`, `session/`</sub>

### 8. Preview and PDF

Same idea (a separate Java process makes the PDF), with more room.

| Topic | Before | After |
|---|---|---|
| **PDF memory / time** | 192 MB / 45 s | 768 MB / 120 s |
| **At once** | 2 reports, then "busy" | 2 PDFs; others wait, then "busy" |
| **Preview** | Made together with the PDF | Preview first; PDF made when requested |
| **Languages** | DejaVu font | Noto, Droid, Nanum; right-to-left text |
| **Sources** | `S` references and Sources appendix | `S` references, Sources section, and "x of y supplied values are shown" |
| **File name** | From the report title | From the File name box in Export (the server itself sends `report.pdf`) |

<sub>Code: previous `PdfService`, `PdfWorker` · new `pdf/`, `render/`, `font/`, `format/`</sub>

### 9. Privacy and security

Protection against other websites got stronger; participant selection is gone.

| Topic | Before | After |
|---|---|---|
| **Leaving people out** | Tick participants; hidden ones never enter the report, with a final check of the HTML | Exclude records by a column value; matching names are withheld. No equivalent final check found |
| **Other websites calling the app** | No host or origin check | Refused (403) |
| **Page protection** | Policy on report preview | Policy on all pages; sandboxed preview |
| **Login** | None | None |

<sub>Code: previous `ModelAdapter.checkDisclosure`, `Errors` · new `web/LocalOnlyFilter`, `mapping/RecordExclusions`</sub>

### 10. For developers

New package, new API, newer libraries.

| Topic | Before | After |
|---|---|---|
| **API style** | Send the file again on every call (multipart) | Upload once, get a session, then send JSON |
| **Errors** | `{code, message}` | `{problems:[{severity, code, message, location, hint}]}` |
| **Java package** | `org.ecosphere.srg`, about 8,000 lines | `eu.ecosphere.smartreport`, about 14,400 decompiled lines |
| **Stack** | Spring Boot 3.5.8, Angular 20.3, Jackson 2 | Spring Boot 4.1.4, Angular 22.3, Jackson 3 |
| **Tests** | JUnit, frontend and browser tests | None in the package |
| **Starting it** | `java -jar smart-report.jar` (8080) | Also a Windows launcher (8082) that finds Java |

<sub>Code: previous `ReportApi` · new `web/`</sub>

## Part 2: File by file

385 entries: **249 added, 133 removed, 3 changed**. Click a group to open it. Line counts are from the diff; for new code they count decompiled or reformatted lines.

<details>
<summary><b>Previous Java code</b> (36 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `Assets.java` | Bundled logos and fonts | Removed | −29 |
| `AutoPlan.java` | Record of how an unfamiliar file was read | Removed | −47 |
| `AutoPlanner.java` | Guesses records, participant, period and measures | Removed | −400 |
| `CashChart.java` | Data behind the cash flow charts | Removed | −88 |
| `CashCharts.java` | Draws the cash flow charts | Removed | −466 |
| `Chart.java` | Small trend line pictures | Removed | −52 |
| `Errors.java` | Error answers, and private-response headers | Removed | −60 |
| `FindingsSource.java` | Feeds report figures to the findings rules | Removed | −70 |
| `HvacAdapter.java` | Reader for the HVAC model | Removed | −363 |
| `Inputs.java` | Parses and validates input, picks the reader | Removed | −175 |
| `MappedAdapter.java` | Reader driven by a field mapping | Removed | −310 |
| `ModelAdapter.java` | Common report model and participant disclosure check | Removed | −260 |
| `PdfService.java` | Starts the PDF process | Removed | −97 |
| `PdfWorker.java` | Makes the PDF | Removed | −65 |
| `Problem.java` | Error type | Removed | −20 |
| `RecordDiscovery.java` | Lists fields for mapping | Removed | −204 |
| `Renderer.java` | Builds the HTML report | Removed | −456 |
| `ReportApi.java` | HTTP endpoints | Removed | −234 |
| `ReportStore.java` | Short-term report cache | Removed | −69 |
| `ReportTemplate.java` | Reads `.srg` layouts | Removed | −285 |
| `ReportingAdapter.java` | Reader for Ecosphere result files | Removed | −955 |
| `ResultArchive.java` | Reads ZIPs of results | Removed | −112 |
| `SeriesAdapter.java` | Reader for participant time series | Removed | −63 |
| `Visuals.java` | Chart and diagram engine | Removed | −1,712 |
| `VppAdapter.java` | Reader for the VPP business case | Removed | −435 |
| `findings/CompletenessRule.java` | Finds gaps between participants | Removed | −144 |
| `findings/Dataset.java` | Figures grouped by measure and unit | Removed | −127 |
| `findings/ExtremeRule.java` | Highest and lowest values | Removed | −190 |
| `findings/Finding.java` | One highlight | Removed | −43 |
| `findings/FindingInput.java` | Input to the rules | Removed | −38 |
| `findings/FindingRule.java` | Rule interface | Removed | −32 |
| `findings/FindingSet.java` | Result of a run | Removed | −14 |
| `findings/FindingsEngine.java` | Runs the rules | Removed | −103 |
| `findings/FlagRule.java` | Flags negative and zero values | Removed | −146 |
| `findings/Limits.java` | Caps for a run | Removed | −15 |
| `findings/PeriodChangeRule.java` | Change from first to last period | Removed | −151 |

</details>

<details>
<summary><b>New Java code: chart</b> (40 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `chart/AxisScale.java` | Axis range and tick values | Added | +83 |
| `chart/BottomAxis.java` | Labels along the bottom | Added | +144 |
| `chart/ChartAdvice.java` | Suggestions plus what is missing | Added | +7 |
| `chart/ChartAdvisor.java` | Suggests charts | Added | +71 |
| `chart/ChartFields.java` | Which columns can be drawn | Added | +111 |
| `chart/ChartImage.java` | Finished picture and notes | Added | +10 |
| `chart/ChartInput.java` | Data and settings for one chart | Added | +64 |
| `chart/ChartPalette.java` | Colours and contrast | Added | +85 |
| `chart/ChartRenderer.java` | Chooses and runs the chart type | Added | +71 |
| `chart/ChartSpec.java` | Settings of one chart | Added | +57 |
| `chart/ChartSuggestion.java` | Suggested chart and reason | Added | +4 |
| `chart/ChartText.java` | Text wrapping | Added | +57 |
| `chart/ChartTitles.java` | Default titles | Added | +50 |
| `chart/ChartType.java` | The nine chart types | Added | +13 |
| `chart/ChartUnavailable.java` | Why a chart cannot be drawn | Added | +7 |
| `chart/ComparisonCharts.java` | Charts for comparisons | Added | +68 |
| `chart/Drawing.java` | Collects shapes and notes | Added | +78 |
| `chart/GroupedBarChart.java` | Grouped bars | Added | +101 |
| `chart/HorizontalBarChart.java` | Horizontal bars | Added | +109 |
| `chart/Legend.java` | Legend | Added | +87 |
| `chart/Mark.java` | Basic shapes | Added | +55 |
| `chart/MarkPainter.java` | Turns shapes into PNG | Added | +252 |
| `chart/MarkerSpec.java` | Marker settings | Added | +4 |
| `chart/Markers.java` | Draws markers | Added | +112 |
| `chart/Measure.java` | Units and shared axis rules | Added | +83 |
| `chart/MissingForChart.java` | Explains missing data | Added | +33 |
| `chart/NetworkChart.java` | Draws link diagrams | Added | +344 |
| `chart/NetworkLayout.java` | Places network nodes | Added | +248 |
| `chart/NumberedKey.java` | Numbered key for crowded labels | Added | +60 |
| `chart/PlotFrame.java` | Plot area | Added | +62 |
| `chart/PointChart.java` | Line, step, band, scatter, profile | Added | +245 |
| `chart/PositionAxis.java` | Date, number or name axis | Added | +180 |
| `chart/RowLabels.java` | Row labels | Added | +70 |
| `chart/Series.java` | Values of one series | Added | +37 |
| `chart/SeriesReader.java` | Splits a table into series | Added | +237 |
| `chart/SeriesStyle.java` | Dashes, markers, fills | Added | +49 |
| `chart/TableCharts.java` | Suggestions from table shape | Added | +224 |
| `chart/TextBlock.java` | Wrapped text size | Added | +10 |
| `chart/TimeTicks.java` | Date and time ticks | Added | +98 |
| `chart/TimelineChart.java` | Timelines | Added | +159 |

</details>

<details>
<summary><b>New Java code: comparison</b> (33 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `comparison/ComparedField.java` | One compared figure and its conflicts | Added | +63 |
| `comparison/ComparisonAdvisor.java` | Suggests comparisons and choices | Added | +75 |
| `comparison/ComparisonEngine.java` | Runs a comparison | Added | +152 |
| `comparison/ComparisonGroup.java` | One result table with explanation | Added | +15 |
| `comparison/ComparisonResult.java` | Groups and problems | Added | +11 |
| `comparison/ComparisonSide.java` | One side and its filters | Added | +6 |
| `comparison/ComparisonSpec.java` | Full comparison settings | Added | +9 |
| `comparison/ComparisonSuggestion.java` | Suggestion and reason | Added | +4 |
| `comparison/Condition.java` | Field equals value | Added | +4 |
| `comparison/Conflict.java` | Why two values must not be compared | Added | +60 |
| `comparison/Drafts.java` | Helpers for suggestions | Added | +33 |
| `comparison/FieldOptions.java` | Selectable values of a field | Added | +6 |
| `comparison/GroupBuilder.java` | Builds matched and unmatched tables | Added | +205 |
| `comparison/KeyColumns.java` | Key columns of both sides | Added | +72 |
| `comparison/KeyFinder.java` | Finds usable keys | Added | +64 |
| `comparison/KeyMatcher.java` | Matches by key | Added | +82 |
| `comparison/ManualMatcher.java` | Matches by hand pairs | Added | +65 |
| `comparison/MatchMode.java` | Keys, manual or unaligned | Added | +7 |
| `comparison/MatchedRows.java` | Matches and leftovers | Added | +13 |
| `comparison/OptionValue.java` | Value and row count | Added | +4 |
| `comparison/Outcome.java` | Figure to compare, with supplied changes | Added | +6 |
| `comparison/ProfiledTable.java` | Table with column facts | Added | +32 |
| `comparison/ResultColumns.java` | Result column IDs | Added | +46 |
| `comparison/RowDrafts.java` | Suggests comparing rows with rows | Added | +150 |
| `comparison/RowMatch.java` | Matched row objects | Added | +6 |
| `comparison/RowPair.java` | Hand-picked pair | Added | +4 |
| `comparison/SelectedSide.java` | Rows chosen for a side | Added | +11 |
| `comparison/SideFilter.java` | Applies side conditions | Added | +38 |
| `comparison/SideOptions.java` | Choices for a side | Added | +6 |
| `comparison/SpecCheck.java` | Validates comparison settings | Added | +142 |
| `comparison/SuppliedChange.java` | A change value found in your file | Added | +13 |
| `comparison/TableDrafts.java` | Suggests comparing tables or columns | Added | +156 |
| `comparison/TableLayout.java` | Assembles result tables | Added | +28 |

</details>

<details>
<summary><b>New Java code: data</b> (17 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `data/Cell.java` | One table cell and its state | Added | +53 |
| `data/CellIdentity.java` | Value used for matching | Added | +24 |
| `data/CellState.java` | Value, missing, null, empty … | Added | +14 |
| `data/CellText.java` | Text of a cell | Added | +18 |
| `data/CollectionKind.java` | Type of data group | Added | +11 |
| `data/Column.java` | Column definition | Added | +12 |
| `data/ColumnFacts.java` | What a column contains | Added | +35 |
| `data/Coverage.java` | Shown versus supplied values | Added | +8 |
| `data/DataTable.java` | Table | Added | +29 |
| `data/IsoDate.java` | Date parsing | Added | +50 |
| `data/KeyPair.java` | Matching field pair | Added | +4 |
| `data/NumberScale.java` | As stored, fraction or plain | Added | +7 |
| `data/Row.java` | Table row | Added | +12 |
| `data/SourceRef.java` | File and place | Added | +4 |
| `data/SourceValue.java` | Raw value with its place | Added | +4 |
| `data/ValueFacts.java` | Collects column statistics | Added | +87 |
| `data/ValueType.java` | Text, number, boolean, null | Added | +8 |

</details>

<details>
<summary><b>New Java code: design</b> (13 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `design/Appearance.java` | Font and accent | Added | +7 |
| `design/Block.java` | One report section | Added | +7 |
| `design/BlockLine.java` | Reads and writes block lines | Added | +80 |
| `design/BlockType.java` | Kinds of section | Added | +12 |
| `design/ChartDirective.java` | Chart block syntax | Added | +112 |
| `design/Design.java` | Whole layout | Added | +6 |
| `design/DesignCheck.java` | Layout plus problems | Added | +7 |
| `design/DesignParser.java` | Reads `.srg` | Added | +186 |
| `design/DesignPlanner.java` | Makes a default layout | Added | +36 |
| `design/DesignSyntaxException.java` | Syntax error | Added | +7 |
| `design/DesignText.java` | Writes `.srg` | Added | +95 |
| `design/Directive.java` | `{{> …}}` syntax | Added | +130 |
| `design/Placeholder.java` | `${group.field}` in text | Added | +38 |

</details>

<details>
<summary><b>New Java code: discovery</b> (15 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `discovery/CollectionProfile.java` | Summary of a group | Added | +9 |
| `discovery/FieldProfile.java` | Summary of a field | Added | +19 |
| `discovery/FieldProfiler.java` | Profiles fields | Added | +56 |
| `discovery/Labels.java` | Readable names | Added | +51 |
| `discovery/LocatedValue.java` | Value with its place | Added | +51 |
| `discovery/PathPattern.java` | Path such as /stations/* | Added | +37 |
| `discovery/RecordFlattener.java` | Turns nesting into rows | Added | +70 |
| `discovery/RecordGroup.java` | Rows of one path | Added | +25 |
| `discovery/Shapes.java` | Recognises data shapes | Added | +87 |
| `discovery/SourceGroup.java` | Group with its records | Added | +27 |
| `discovery/SourceRecord.java` | One record | Added | +15 |
| `discovery/SourceStructure.java` | Structure of one file | Added | +14 |
| `discovery/StructureDiscovery.java` | Entry point of discovery | Added | +65 |
| `discovery/StructureReader.java` | Walks the JSON | Added | +130 |
| `discovery/Uncertainties.java` | "Please check" notes | Added | +52 |

</details>

<details>
<summary><b>New Java code: document</b> (11 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `document/ChartTables.java` | Tables behind charts | Added | +69 |
| `document/ComparisonSection.java` | Comparison in the report | Added | +99 |
| `document/ContentBlock.java` | Heading, text, table, chart, break | Added | +27 |
| `document/ContentPlan.java` | Lays out sections in order | Added | +164 |
| `document/DesignCoverage.java` | Counts shown values | Added | +103 |
| `document/DocumentBuilder.java` | Builds the report | Added | +60 |
| `document/ReportDocument.java` | Finished report model | Added | +31 |
| `document/ReportProperties.java` | Cell and chart limits | Added | +8 |
| `document/SizeLimit.java` | Refuses oversized reports | Added | +51 |
| `document/TableSelection.java` | Picks columns | Added | +28 |
| `document/TextResolver.java` | Fills placeholders | Added | +62 |

</details>

<details>
<summary><b>New Java code: font</b> (3 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `font/BundledFonts.java` | Font files | Added | +68 |
| `font/DrawingFonts.java` | Fonts for chart text | Added | +80 |
| `font/ReportFont.java` | Sans, serif, mono | Added | +7 |

</details>

<details>
<summary><b>New Java code: format</b> (2 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `format/ValueFormatter.java` | Number and empty-state display | Added | +87 |
| `format/VisibleText.java` | Makes invisible characters visible | Added | +40 |

</details>

<details>
<summary><b>New Java code: json</b> (7 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `json/JsonLimits.java` | Reading limits | Added | +31 |
| `json/JsonPointer.java` | Value addresses | Added | +24 |
| `json/JsonProblems.java` | Readable JSON errors | Added | +88 |
| `json/JsonReader.java` | Strict reader | Added | +65 |
| `json/JsonTreeBuilder.java` | Builds the value tree | Added | +122 |
| `json/JsonValue.java` | Value types | Added | +35 |
| `json/TextDecoder.java` | Encoding check | Added | +66 |

</details>

<details>
<summary><b>New Java code: library</b> (6 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `library/LibraryEntry.java` | Saved item | Added | +9 |
| `library/LibraryException.java` | Library error | Added | +10 |
| `library/LibraryKind.java` | Reports or templates | Added | +18 |
| `library/LibraryProperties.java` | Folder setting | Added | +9 |
| `library/LibraryStore.java` | Reads and writes the folder | Added | +224 |
| `library/StoredFile.java` | Saved data file | Added | +4 |

</details>

<details>
<summary><b>New Java code: mapping</b> (28 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `mapping/BoundCollection.java` | Mapping group tied to data | Added | +23 |
| `mapping/BoundMapping.java` | Mapping tied to data | Added | +82 |
| `mapping/CellReader.java` | Reads cells | Added | +91 |
| `mapping/CollectionBinding.java` | Settings for a group | Added | +17 |
| `mapping/CoverageLedger.java` | Tracks shown and omitted values | Added | +138 |
| `mapping/DataProjector.java` | Produces tables | Added | +79 |
| `mapping/FieldBinding.java` | Settings for a field | Added | +6 |
| `mapping/Link.java` | Connection between groups | Added | +7 |
| `mapping/LinkIndex.java` | Looks up linked records | Added | +117 |
| `mapping/LinkSuggester.java` | Suggests connections | Added | +156 |
| `mapping/Mapping.java` | Whole mapping | Added | +11 |
| `mapping/MappingCheck.java` | Check result | Added | +11 |
| `mapping/MappingRules.java` | Validity rules | Added | +146 |
| `mapping/MappingSuggester.java` | Makes a first mapping | Added | +97 |
| `mapping/MappingValidator.java` | Checks mapping against data | Added | +169 |
| `mapping/NameFinder.java` | Finds excluded names in text | Added | +97 |
| `mapping/Projection.java` | Tables, coverage, notes | Added | +10 |
| `mapping/RecordExclusions.java` | Leaves records out | Added | +261 |
| `mapping/RecordFilter.java` | Which values to exclude | Added | +6 |
| `mapping/RecordRoles.java` | Guesses ID, name, period, figure | Added | +201 |
| `mapping/ReferenceCycles.java` | Detects circular references | Added | +106 |
| `mapping/RemapAdvisor.java` | Helps when fields moved | Added | +115 |
| `mapping/RemapSuggestion.java` | Replacement candidates | Added | +6 |
| `mapping/RoleIds.java` | Stable IDs | Added | +73 |
| `mapping/SlotAssigner.java` | Matches files to mapping slots | Added | +96 |
| `mapping/SourceGroup.java` | Same group across files | Added | +45 |
| `mapping/SourceSlot.java` | File slot in a mapping | Added | +4 |
| `mapping/TableBuilder.java` | Builds tables, adds linked fields | Added | +150 |

</details>

<details>
<summary><b>New Java code: pdf</b> (6 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `pdf/PdfFailedException.java` | PDF error | Added | +16 |
| `pdf/PdfProperties.java` | Memory, time, concurrency | Added | +9 |
| `pdf/PdfService.java` | Runs the PDF process | Added | +111 |
| `pdf/PdfWorker.java` | Makes the PDF | Added | +83 |
| `pdf/WorkFolder.java` | Temporary folder and cleanup | Added | +89 |
| `pdf/WorkerCommand.java` | Builds the Java command | Added | +58 |

</details>

<details>
<summary><b>New Java code: problem</b> (2 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `problem/InvalidInputException.java` | Input error | Added | +20 |
| `problem/Problem.java` | Severity, code, message, hint | Added | +21 |

</details>

<details>
<summary><b>New Java code: render</b> (8 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `render/ColumnPlan.java` | Column widths and table panels | Added | +117 |
| `render/DisplayText.java` | Right-to-left and wide text | Added | +41 |
| `render/GridBuilder.java` | Table grids | Added | +142 |
| `render/HtmlRenderer.java` | Preview and print HTML | Added | +57 |
| `render/PageBuilder.java` | Builds the page model | Added | +174 |
| `render/PageModel.java` | Data for the templates | Added | +100 |
| `render/SourceIndex.java` | Numbers the sources | Added | +195 |
| `render/ValueViews.java` | Cell display | Added | +108 |

</details>

<details>
<summary><b>New Java code: report</b> (6 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `report/Report.java` | Cached preview and PDF | Added | +32 |
| `report/ReportData.java` | Data for a report | Added | +29 |
| `report/ReportDataReader.java` | Applies mapping, filters, comparison | Added | +38 |
| `report/ReportRequest.java` | API request body | Added | +17 |
| `report/ReportService.java` | Creates reports | Added | +140 |
| `report/ReportView.java` | API answer | Added | +10 |

</details>

<details>
<summary><b>New Java code: session</b> (2 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `session/SessionService.java` | Manages upload sessions | Added | +140 |
| `session/StudioSession.java` | One session | Added | +24 |

</details>

<details>
<summary><b>New Java code: source</b> (13 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `source/ArchivePath.java` | Safe ZIP paths | Added | +59 |
| `source/ArchiveReader.java` | Reads ZIP entries | Added | +137 |
| `source/DocumentReader.java` | Reads one JSON with limits | Added | +99 |
| `source/FileReference.java` | A file naming another | Added | +4 |
| `source/FileResult.java` | Accepted or why not | Added | +7 |
| `source/InputLimits.java` | Upload limits | Added | +15 |
| `source/Intake.java` | Upload result | Added | +6 |
| `source/IntakeSource.java` | Accepted file | Added | +6 |
| `source/ReferenceFinder.java` | Connects referring files | Added | +62 |
| `source/SourceDocument.java` | Parsed file | Added | +16 |
| `source/SourceReader.java` | Entry point for uploads | Added | +42 |
| `source/UploadedFile.java` | Name and bytes | Added | +4 |
| `source/ZipArchive.java` | ZIP format reader | Added | +197 |

</details>

<details>
<summary><b>New Java code: storage</b> (3 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `storage/ExpiredException.java` | Item no longer kept | Added | +10 |
| `storage/ExpiringStore.java` | Timed, size-capped store | Added | +57 |
| `storage/StorageProperties.java` | Lifetimes and counts | Added | +14 |

</details>

<details>
<summary><b>New Java code: web</b> (12 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `web/ApiErrors.java` | Error answers | Added | +82 |
| `web/LibraryController.java` | Library endpoints | Added | +114 |
| `web/LocalOnlyFilter.java` | Local-only and security headers | Added | +58 |
| `web/ReportController.java` | Chart, layout and report endpoints | Added | +92 |
| `web/ReportFontResources.java` | Serves fonts to the preview | Added | +23 |
| `web/ReportPolicy.java` | Preview security policy | Added | +8 |
| `web/SessionController.java` | Upload and session endpoints | Added | +80 |
| `web/SessionView.java` | Session answer | Added | +20 |
| `web/SourceView.java` | File details in answers | Added | +17 |
| `web/TableController.java` | Table and comparison endpoints | Added | +113 |
| `web/UploadConfiguration.java` | Multipart limits | Added | +23 |
| `web/Uploads.java` | Reads uploaded files | Added | +30 |

</details>

<details>
<summary><b>New Java code: start-up</b> (1 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `SmartReportApplication.java` | Starts the app | Changed | +7 −5 |

</details>

<details>
<summary><b>Interface (screens)</b> (30 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `frontend-build/index.html` | New page shell | Added | +14 |
| `frontend-build/main.js` | New app, built and bundled (includes Angular) | Added | +18,765 |
| `frontend-build/styles.css` | New styles | Added | +1,282 |
| `frontend/build.mjs` | Frontend build script | Removed | −37 |
| `frontend/package-lock.json` | Locked dependency versions | Removed | −1,486 |
| `frontend/package.json` | Frontend dependencies | Removed | −26 |
| `frontend/src/api.ts` | Server calls | Removed | −190 |
| `frontend/src/blocks.html` | Block editor markup | Removed | −70 |
| `frontend/src/blocks.ts` | Block editor | Removed | −261 |
| `frontend/src/editor.html` | Editor markup | Removed | −163 |
| `frontend/src/editor.ts` | Editor logic | Removed | −131 |
| `frontend/src/errors.ts` | Friendly errors | Removed | −318 |
| `frontend/src/filename.ts` | Safe PDF names | Removed | −18 |
| `frontend/src/history.ts` | Undo and redo | Removed | −60 |
| `frontend/src/icons.ts` | Icons | Removed | −140 |
| `frontend/src/index.html` | Page shell | Removed | −15 |
| `frontend/src/layout.ts` | Section order and `.srg` text | Removed | −394 |
| `frontend/src/main.ts` | Main component | Removed | −1,575 |
| `frontend/src/mapper.html` | Mapping screen markup | Removed | −121 |
| `frontend/src/mapper.ts` | Mapping screen | Removed | −216 |
| `frontend/src/mapping.ts` | Mapping logic | Removed | −271 |
| `frontend/src/styles.css` | Styles | Removed | −2,541 |
| `frontend/src/workspace.html` | Report workspace markup | Removed | −700 |
| `frontend/test/api.test.mjs` | Frontend tests for api | Removed | −35 |
| `frontend/test/errors.test.mjs` | Frontend tests for errors | Removed | −64 |
| `frontend/test/filename.test.mjs` | Frontend tests for filename | Removed | −23 |
| `frontend/test/history.test.mjs` | Frontend tests for history | Removed | −55 |
| `frontend/test/layout.test.mjs` | Frontend tests for layout | Removed | −261 |
| `frontend/test/mapping.test.mjs` | Frontend tests for mapping | Removed | −112 |
| `frontend/tsconfig.json` | TypeScript settings | Removed | −5 |

</details>

<details>
<summary><b>Templates, settings, fonts, examples, build</b> (22 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `pom.xml` | Build settings and dependencies | Changed | +127 −14 |
| `src/main/resources/application.properties` | Old settings | Removed | −18 |
| `src/main/resources/application.yaml` | New settings | Added | +20 |
| `src/main/resources/blocks/actors.ftlh` | Participant list template | Removed | −3 |
| `src/main/resources/blocks/end.ftlh` | Report ending and sources template | Removed | −4 |
| `src/main/resources/blocks/start.ftlh` | Report start and style template | Removed | −27 |
| `src/main/resources/blocks/table.ftlh` | Table template | Removed | −13 |
| `src/main/resources/blocks/visual.ftlh` | Chart template | Removed | −1 |
| `src/main/resources/fonts/LICENSE` | DejaVu licence | Removed | −78 |
| `src/main/resources/fonts/LICENSE-DroidSansFallback-Apache-2.0.txt` | Droid licence | Added | +190 |
| `src/main/resources/fonts/LICENSE-NanumGothic-OFL.txt` | Nanum licence | Added | +96 |
| `src/main/resources/fonts/LICENSE-Noto-OFL.txt` | Noto licence | Added | +100 |
| `src/main/resources/fonts/README.md` | Font list and checksums | Added | +41 |
| `src/main/resources/report/parts.ftl` | Report parts template | Added | +70 |
| `src/main/resources/report/report.ftl` | Main report template | Added | +28 |
| `src/main/resources/report/sources.ftl` | Sources and coverage template | Added | +14 |
| `src/main/resources/report/style.ftl` | Report styling | Added | +70 |
| `src/main/resources/static/examples/brief.srg` | Example layout | Removed | −6 |
| `src/main/resources/static/examples/business.srg` | Example layout | Removed | −16 |
| `src/main/resources/static/examples/hvac.json` | Built-in example data | Removed | −3,542 |
| `src/main/resources/static/examples/hvac.srg` | Example layout | Removed | −11 |
| `src/main/resources/static/examples/vpp.json` | Built-in example data | Removed | −4,625 |

</details>

<details>
<summary><b>Tests</b> (19 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `src/test/java/org/ecosphere/srg/AutoPlanTest.java` | Tests: Auto Plan | Removed | −188 |
| `src/test/java/org/ecosphere/srg/FindingsSourceTest.java` | Tests: Findings Source | Removed | −79 |
| `src/test/java/org/ecosphere/srg/Fixtures.java` | Test helpers | Removed | −26 |
| `src/test/java/org/ecosphere/srg/HvacProfileTest.java` | Tests: Hvac Profile | Removed | −116 |
| `src/test/java/org/ecosphere/srg/MappingTest.java` | Tests: Mapping | Removed | −160 |
| `src/test/java/org/ecosphere/srg/ReportApiTest.java` | Tests: Report Api | Removed | −407 |
| `src/test/java/org/ecosphere/srg/ReportingTest.java` | Tests: Reporting | Removed | −364 |
| `src/test/java/org/ecosphere/srg/SeriesTest.java` | Tests: Series | Removed | −37 |
| `src/test/java/org/ecosphere/srg/SingleTableTest.java` | Tests: Single Table | Removed | −148 |
| `src/test/java/org/ecosphere/srg/ValidationTest.java` | Tests: Validation | Removed | −217 |
| `src/test/java/org/ecosphere/srg/VisualLayoutTest.java` | Tests: Visual Layout | Removed | −257 |
| `src/test/java/org/ecosphere/srg/VisualsTest.java` | Tests: Visuals | Removed | −128 |
| `src/test/java/org/ecosphere/srg/findings/FindingsEngineTest.java` | Tests: Findings Engine | Removed | −306 |
| `src/test/java/org/ecosphere/srg/findings/NumberIntegrityTest.java` | Tests: Number Integrity | Removed | −141 |
| `tests/browser-cash-flow.mjs` | Browser test, cash flow | Removed | −118 |
| `tests/browser-ui-ux.mjs` | Browser test, interface | Removed | −304 |
| `tests/browser.mjs` | Browser test, main flow | Removed | −341 |
| `tests/make_cash_flow_sample.py` | Makes sample data | Removed | −220 |
| `tests/tables.mjs` | Browser test, table split and join | Removed | −115 |

</details>

<details>
<summary><b>Documents and launch scripts</b> (19 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `.gitignore` | Files Git ignores | Removed | −8 |
| `PROJECT-README.md` | Previous main README | Removed | −258 |
| `README.md` | App README, replaced | Changed | +44 −79 |
| `RUN-GUIDE.md` | Step-by-step run guide | Removed | −124 |
| `Start Smart Report Studio.cmd` | Windows launcher | Added | +9 |
| `docs/AUTO-MODEL-PLAN.md` | Plan for reading any JSON | Removed | −247 |
| `docs/CASH-FLOW.md` | Cash flow results and charts | Removed | −64 |
| `docs/CODE-WALKTHROUGH.md` | Follows one figure through the code | Removed | −32 |
| `docs/FIELD-MAPPING.md` | Mapping guide | Removed | −42 |
| `docs/INPUT-CONTRACT.md` | Input and disclosure rules | Removed | −76 |
| `docs/INSIGHTS.md` | Highlights layer plan | Removed | −157 |
| `docs/SERIES.md` | Participant series format | Removed | −8 |
| `docs/SOURCE-REVIEW.md` | What source materials establish | Removed | −36 |
| `docs/TEMPLATES.md` | Layout authoring | Removed | −46 |
| `docs/VERIFICATION.md` | Test evidence and limits | Removed | −32 |
| `docs/VISUALIZATIONS.md` | Chart rules | Removed | −150 |
| `docs/windows.md` | Windows guide | Added | +130 |
| `scripts/java.ps1` | Finds Java 21 | Added | +78 |
| `scripts/start.ps1` | Starts the app and opens the browser | Added | +119 |

</details>

<details>
<summary><b>Sample files</b> (31 files)</summary>

| File | What it is | Status | Lines |
|---|---|---|---|
| `samples/brief.html` | Sample report output | Removed | −236 |
| `samples/business.html` | Sample report output | Removed | −2,291 |
| `samples/hvac.html` | Sample report output | Removed | −285 |
| `samples/mapped-partner-report.html` | Sample report output | Removed | −100 |
| `samples/selected.html` | Sample report output | Removed | −551 |
| `samples/solar-report-design.html` | Sample report output | Removed | −101 |
| `try-it/README.md` | Explains the sample files | Removed | −16 |
| `try-it/README.txt` | Explains the sample files | Added | +30 |
| `try-it/brief.srg` | Sample layout | Removed | −6 |
| `try-it/business.srg` | Sample layout | Removed | −17 |
| `try-it/cash-flow-ledger.json` | Sample data | Removed | −1,984 |
| `try-it/choir-festival.json` | Sample data | Added | +44 |
| `try-it/community-solar.json` | Sample data | Removed | −56 |
| `try-it/greenhouse-trial.json` | Sample data | Added | +71 |
| `try-it/hvac.json` | Sample data | Removed | −3,542 |
| `try-it/hvac.srg` | Sample layout | Removed | −11 |
| `try-it/library-hours-current.json` | Sample data | Added | +26 |
| `try-it/library-hours-proposed.json` | Sample data | Added | +26 |
| `try-it/participant-metrics.srg` | Sample layout | Removed | −4 |
| `try-it/partner-ledger.json` | Sample data | Removed | −9 |
| `try-it/partner-ledger.mapping.json` | Sample mapping | Removed | −6 |
| `try-it/partner-review.srg` | Sample layout | Removed | −7 |
| `try-it/repair-workshop.json` | Sample data | Removed | −48 |
| `try-it/river-survey.json` | Sample data | Added | +86 |
| `try-it/site-readings.json` | Sample data | Removed | −7 |
| `try-it/site-readings.mapping.json` | Sample mapping | Removed | −5 |
| `try-it/solar-review.srg` | Sample layout | Removed | −5 |
| `try-it/storage-baseline.json` | Sample data | Removed | −33 |
| `try-it/vpp.json` | Sample data | Removed | −4,625 |
| `try-it/workshop-log.json` | Sample data | Removed | −8 |
| `try-it/workshop-log.mapping.json` | Sample mapping | Removed | −5 |

</details>

## Files the diff cannot show

Fonts, logos, screenshots, PDFs, ZIPs and JARs are binary. Previous compiled web files and the 12 unused new bundles are also left out. Every one is listed in [`diff/file-inventory.csv`](diff/file-inventory.csv).

## How sure is this?

- Part 2 is generated from the patch, and a check confirms every entry is listed. The one-line descriptions are written by hand.
- Part 1 comes from reading the previous source and documents, the decompiled new code (key classes in full, others in outline) and test runs of both apps. It is a summary of behaviour, so an exact line-level question is best settled in the diff.

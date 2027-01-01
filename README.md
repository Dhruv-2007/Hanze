<div align="center">

# Smart Report Studio

</div>

<p align="center">Build a report from JSON, check each figure against its source and export a PDF.</p>

<p align="center">
  <a href="https://adoptium.net/"><img src="docs/badges/java.svg" alt="Java 21"></a>
  <a href="https://spring.io/projects/spring-boot"><img src="docs/badges/spring-boot.svg" alt="Spring Boot 4.1.4"></a>
  <a href="https://angular.dev/"><img src="docs/badges/angular.svg" alt="Angular 22.3.4"></a>
  <a href="#editor-walkthrough"><img src="docs/badges/input.svg" alt="Input JSON / ZIP"></a>
  <a href="#6-export-and-reopen"><img src="docs/badges/export.svg" alt="Export PDF"></a>
  <a href="#runtime-and-storage"><img src="docs/badges/runtime.svg" alt="Runtime Local"></a>
</p>

<p align="center"><a href="#technical-specifications">Technical specifications</a> · <a href="#quick-start">Quick start</a> · <a href="#editor-walkthrough">Editor walkthrough</a> · <a href="#compare-two-files">Compare two files</a> · <a href="#sample-checks">Sample checks</a></p>

![Three monitoring stations plotted by date, with the readings above the chart and graph settings on the right](docs/images/chart.png)

*The same river survey appears as a table and a line chart. Select a reading to inspect the JSON behind it.*

## Technical specifications

| Component | Technology | Role |
| --- | --- | --- |
| Browser interface | Angular 22.3.4 | Edit sections, inspect source values and configure charts |
| Local server | Java 21, Spring Boot 4.1.4, Tomcat 11.0.30 | Serve the editor and process reports on your machine |
| Report templates | FreeMarker 2.3.35 | Turn report sections and source references into HTML |
| PDF export | OpenHTMLtoPDF 1.5.7, Apache PDFBox 3.0.8 | Render the report as a downloadable PDF |

## Quick start

Download the [repository ZIP](https://github.com/Dhruv-2007/Hanze/archive/refs/heads/main.zip), extract it and check that `java -version` reports Java 21. The package includes the browser interface and server libraries.

**Windows** — Open `SmartReportStudio` and double-click `Start Smart Report Studio.cmd`. Keep the terminal open while you work. See the [Windows guide](SmartReportStudio/docs/windows.md) for Java setup and alternate ports.

**macOS or Linux** — From the repository root, run

```sh
cd SmartReportStudio
java -cp "smart-report-expanded/BOOT-INF/classes:smart-report-expanded/BOOT-INF/lib/*" eu.ecosphere.smartreport.SmartReportApplication --server.address=127.0.0.1 --server.port=8082
```

Open [127.0.0.1:8082](http://127.0.0.1:8082/). Stop the server with Ctrl+C.

## Editor walkthrough

### 1. Import a survey

Choose **New report** → **Browse files** and open [river-survey.json](SmartReportStudio/try-it/river-survey.json) from the extracted `try-it` folder. You can also drop a JSON file or ZIP into the dialog.

![New report dialog with a drop area and Browse files button](docs/images/start.png)

*The editor creates a draft as soon as the file opens. You can review the first report before deciding how to format it.*

### 2. Read the draft

Use **Sections** on the left to jump to **stations**. Each row describes a location. In **stations / readings**, each row describes one visit. Follow **Belongs to** to see which station recorded it.

![River survey draft with the sections list, nested readings and Style controls](docs/images/report.png)

*Select a section to edit it in the right panel. Open **Style** for report-wide choices such as typeface, colour and number format.*

### 3. Trace a reading

Select **84.5** in the first row of **stations / readings**. The source panel identifies the file and the exact field. Use **Back to figure** to return to the table.

![Source panel showing river-survey.json and the path to the first depth reading](docs/images/source.png)

*The path `/stations/0/readings/0/depth_cm` identifies the first reading at the first station. On 22 September, R-01 has a depth of `0` and a clarity of `null`. Only the depth has a numeric value.*

### 4. Check how the file was read

Switch to **Data**. Select **stations** and review the **ID column**. In this example, `code` identifies the station. Expand the readings list to inspect all eight rows before changing which records to include.

![Data view showing the raw station rows, inclusion controls and ID column selection](docs/images/data.png)

*Use **Data** to review the records behind the report. Return to **Report** to change how those records appear on the page.*

### 5. Adjust the graph

Select **depth cm by day** under **Graphs** to reproduce the [opening view](#smart-report-studio).

| Graph control | Selection | Effect |
| --- | --- | --- |
| Data group | stations / readings | Use one observation per row |
| Kind of graph | Line chart | Follow readings over time |
| Along the bottom | day | Place each visit on the date axis |
| Split by | Belongs to | Draw one series per station |
| Values | depth cm | Plot depth on the vertical axis |

Check the final point for R-01. The line reaches zero because the file supplies a zero. You can select **clarity** instead to inspect a field with a missing reading.

### 6. Export and reopen

Choose **Export**. Check the file name and coverage count before selecting **Save PDF**. The unchanged sample shows **44 of 44 values**. Leave **Mark as complete** unchecked to keep working on the draft.

![Export dialog with coverage, completion, template and Save PDF controls](docs/images/export.png)

*The exported survey spans three A4 pages. Look up S8 in the sources to check the first depth reading against the original record.*

Choose **Reports** at the top left to reopen the saved draft. To reuse the layout with different data, choose **Save as template** in the export dialog.

![Reports library showing the saved river survey draft, search and status filters](docs/images/library.png)

*Search by name or filter by **Draft** and **Complete**. The library saves a copy of the input alongside the report.*

## Compare two files

Start a **New report** and select [library-hours-current.json](SmartReportStudio/try-it/library-hours-current.json) and [library-hours-proposed.json](SmartReportStudio/try-it/library-hours-proposed.json) together. Open **Compare** and choose the suggestion pairing the two **branches** lists. Check that **branch** identifies the same location in each file.

![Comparison preview with Harbour and Station matched across two sets of branch records](docs/images/matched.png)

*Station comes first in the proposed file. Matching by branch name keeps its figures paired with Station in the current file.*

| Branch | Current afternoon visits | Proposed afternoon visits | Result |
| --- | ---: | ---: | --- |
| Harbour | 340 | 402 | Matched |
| Station | 0 | 85 | Matched |
| Hillside | 150 | — | Current only |
| Lakeside | — | 75 | Proposed only |

A dash here means the entire branch is absent on that side. Station’s zero is a recorded value. The app shows a change, total or percentage only when the input supplies it.

## Sample checks

Use the [example files](SmartReportStudio/try-it/) to check a different part of the workflow.

| File | Action | Expected result |
| --- | --- | --- |
| `choir-festival.json` | Inspect the text fields and lists | Empty text, an empty list and null remain distinct |
| `greenhouse-trial.json` | Compare **fruit open** and **fruit covered** in **beds**, add **supplied change**, then **Swap sides** | The change disappears because the reverse value is absent |
| `orchard-years.zip` | Check **Data** → **Files**, then compare the two tree lists | The index identifies two files and trees match by name |
| `river-survey.json` | Choose **Compare** → **Custom** and match R-01 with R-02 by day | A date present on only one side appears separately |

## Runtime and storage

The [expanded application](SmartReportStudio/smart-report-expanded/) contains compiled Java classes, frontend bundles and runtime libraries.

Reports, input copies and templates are stored in `SmartReportStudio` under your home directory. Deleting a report removes its saved copy. Your original file stays in place. Keep the library folder separate from the downloaded application when backing up your work.

[Application guide](SmartReportStudio/README.md) · [Sample instructions](SmartReportStudio/try-it/README.txt) · [Change notes](CHANGES.md)

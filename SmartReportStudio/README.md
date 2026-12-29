# Smart Report Studio

Turns any JSON file into a readable report with tables, graphs, traceable sources and a PDF. It compares supplied data
side by side with **Compare**. It runs entirely on your own PC: no internet, no account or login, no telemetry.

The app reads, matches and presents. It never calculates business values: a difference, total or percentage appears only
when your file contains it.

## Use it

On Windows, double-click `Start Smart Report Studio.cmd`, or run it from PowerShell with Java 21:

```powershell
java -cp "smart-report-expanded/BOOT-INF/classes;smart-report-expanded/BOOT-INF/lib/*" eu.ecosphere.smartreport.SmartReportApplication --server.address=127.0.0.1 --server.port=8082
```

Then open <http://127.0.0.1:8082/>. Made-up files to try are in [try-it](try-it). See the [Windows guide](docs/windows.md)
for setup.

**A report at once.** Press **New report** and choose JSON or ZIP files, or drop them on the window. The report opens
ready to read. In the editor you change its sections and style (**Report**), correct how the files are read (**Data**),
**Compare** two sets of records and **Export** a PDF. Changes are saved by themselves.

**Your library.** **Reports** lists saved work as tiles or a list, with search and **All**, **Draft** and **Complete**.
**Templates** keeps a layout and column choices to use with new data.

**Where it is saved.** In the folder `SmartReportStudio` in your home folder: your reports with copies of the files you
chose, and your templates. Your original files are never changed. Deleting a report in the app removes its copy. See the
[Windows guide](docs/windows.md) to move the folder.

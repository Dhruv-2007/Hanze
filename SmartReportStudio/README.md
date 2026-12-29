# Smart Report Studio

Turns any JSON file into a readable report with tables, graphs, traceable sources and a PDF. It compares supplied data
side by side with **Compare**. It runs entirely on your own PC: no internet, no account or login, no telemetry.

The app reads, matches and presents. It never calculates business values: a difference, total or percentage appears only
when your file contains it.

## Use it

On Windows, double-click `Start Smart Report Studio.cmd`, or run it from PowerShell with Java 21:

```powershell
java -jar smart-report.jar --server.port=8082
```

Then open <http://127.0.0.1:8082/>. Made-up files to try are in [try-it](try-it). See the [Windows guide](docs/windows.md)
for setup, and the [demo script](docs/demo.md) for a tour. Sample PDFs are in [docs/examples](docs/examples).

**A report at once.** Press **New report** and choose JSON or ZIP files, or drop them on the window. The report opens
ready to read. In the editor you change its sections and style (**Report**), correct how the files are read (**Data**),
**Compare** two sets of records and **Export** a PDF. Changes are saved by themselves.

**Your library.** **Reports** lists saved work as tiles or a list, with search and **All**, **Draft** and **Complete**.
**Templates** keeps a layout and column choices to use with new data.

**Where it is saved.** In the folder `SmartReportStudio` in your home folder: your reports with copies of the files you
chose, and your templates. Your original files are never changed. Deleting a report in the app removes its copy. See the
[Windows guide](docs/windows.md) to move the folder.

## Build it

You need a Java 21 JDK and, for the first build, an internet connection. Maven and Node are fetched by the build.

| | Windows PowerShell | macOS / Linux |
|---|---|---|
| Build with all unit and integration tests | `.\mvnw.cmd package` | `./mvnw package` |
| Backend only | `.\mvnw.cmd "-DskipFrontend=true" test` | `./mvnw -DskipFrontend=true test` |
| Browser tests of the packaged app | `cd e2e; npm ci; npm test` | `cd e2e && npm ci && npm test` |
| Build script, distribution folder | `scripts\build.ps1`, `scripts\package.ps1` | |
| Try the packaged app on a Mac | | `scripts/try-on-mac.sh` |

The result is `target/smart-report.jar`, which contains the interface, fonts and everything else.

## Find your way

| Folder | Content |
|---|---|
| `src/main/java/eu/ecosphere/smartreport` | Backend, one package per responsibility |
| `src/main/resources` | Report template, bundled fonts, settings |
| `frontend` | Angular interface |
| `e2e` | Browser tests of the packaged JAR |
| `docs` | [Architecture](docs/architecture.md), [contracts](docs/contracts.md), [design files](docs/design-format.md), [mapping files](docs/mapping-format.md), [interface changes](docs/interface-changes.md), [verification](docs/verification.md) |

## Contribute

Everyone who changes this repository, including every AI tool and subagent, first reads [AGENTS.md](AGENTS.md) and
[code-quality-prompt.md](code-quality-prompt.md). Claude Code and GitHub Copilot load them through `CLAUDE.md` and
`.github/copilot-instructions.md`. With any other AI tool, load both files explicitly before editing. The normal build
fails when these files are missing, empty or no longer linked. That check does not replace the review they require.

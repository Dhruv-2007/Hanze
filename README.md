<div align="center">

# Smart Report Studio

**Turn any JSON file into a readable report with tables, graphs, traceable sources and a PDF, entirely on your own PC.**

![Java 21](https://img.shields.io/badge/Java-21-1f4f46?style=flat-square)
![Spring Boot 4.1](https://img.shields.io/badge/Spring%20Boot-4.1.4-1f4f46?style=flat-square)
![Angular](https://img.shields.io/badge/Angular-22.3-1f4f46?style=flat-square)
![Runs locally](https://img.shields.io/badge/runs-locally-1f4f46?style=flat-square)

[Quick start](#quick-start) · [Features](#features) · [How it works](#how-it-works) · [Documentation](#documentation) · [What changed](CHANGES.md)

<img src="docs/images/editor.png" alt="Report editor with section list, live report and style panel" width="100%">

</div>

## What it does

You give it JSON files (or a ZIP of them). It works out the lists and values inside, builds a report you can read at once, and lets you adjust it and save a PDF. You do not configure a schema first.

**It presents values and does not calculate business results.** A difference, total or percentage appears only when your file contains it. Missing, `null`, empty and `0` are kept apart.

## Features

| | |
|---|---|
| **Any JSON** | Loose files or ZIP archives. File names referenced inside an archive are followed. |
| **Automatic reading** | Detects groups, field types, labels and likely links. You can correct them in the **Data** view and save the choices as a mapping file. |
| **Traceable figures** | Click a figure to see its file, place (JSON Pointer) and raw value. The PDF ends with a Sources section and a coverage statement. |
| **9 chart types** | Bars, grouped bars, line, step, band, scatter, profile, timeline, network. Charts are suggested from your data. |
| **Compare** | Two sets of records side by side, matched by key, by hand, or left unaligned. |
| **Library** | Reports and templates saved in a folder in your home directory, with thumbnails, search and Draft/Complete status. |
| **Many scripts** | Bundled Noto, Droid and Nanum fonts, with right-to-left support in the PDF. |
| **Local only** | Listens on `127.0.0.1`, refuses foreign hosts and origins, needs no account. |

## Screenshots

| Library | Start a report |
|---|---|
| ![Library of saved reports](docs/images/library.png) | ![New report dialog](docs/images/new-report.png) |
| **Check how the data is read** | **Compare** |
| ![Data view](docs/images/data-view.png) | ![Compare panel](docs/images/compare.png) |
| **Export** | |
| ![Export dialog](docs/images/export.png) | |

## Quick start

You need **Java 21 or newer** ([Temurin](https://adoptium.net)) and `smart-report.jar`.

```bash
java -jar smart-report.jar --server.port=8082
```

Open <http://127.0.0.1:8082/>, press **New report** and choose a file. The `try-it` folder of the app package has made-up examples.

On Windows you can double-click `Start Smart Report Studio.cmd` instead. See [Getting started](docs/GETTING-STARTED.md) for options and troubleshooting.

## How it works

```mermaid
flowchart LR
  A[JSON / ZIP] --> B[source<br/>read safely]
  B --> C[discovery<br/>find structure]
  C --> D[mapping<br/>name and link]
  D --> E[comparison<br/>optional]
  D --> F[design + chart]
  E --> F
  F --> G[document]
  G --> H[HTML preview]
  G --> I[PDF<br/>separate Java process]
```

Details are in [Architecture](docs/ARCHITECTURE.md).

## Documentation

| Document | Contents |
|---|---|
| [Getting started](docs/GETTING-STARTED.md) | Install, run, configure, use, troubleshoot |
| [Architecture](docs/ARCHITECTURE.md) | Packages, data flow, storage |
| [HTTP API](docs/API.md) | Every endpoint, with a working example |
| [File formats](docs/FILE-FORMATS.md) | `.srg` design files, mappings, library folder |
| [Security and limits](docs/SECURITY-AND-LIMITS.md) | Protections and every default limit |
| [Every change, in plain English](CHANGES.md) | Readable version of the diff, area by area and file by file |
| [Comparison with the previous version](docs/COMPARISON.md) | Added, changed, removed, and compatibility |
| [Dependency changes](docs/DEPENDENCIES.md) | Library by library |
| [About the diff](diff/README.md) | What the patch files contain and how they were checked |

## About this repository

This documentation was written from the packaged release (`smart-report.jar`, version 1.0.0). The release has no Java or Angular source, so backend details come from **decompiled** classes and frontend details from the built bundle. The app's original README mentions source folders, tests and further documents (`docs/architecture.md`, `AGENTS.md` and others) that were not in the package.

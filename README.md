# One-shoted-Smart-Report-Generator
## Smart Report Studio

Download and extract the repository ZIP. Open [SmartReportStudio](SmartReportStudio) and double-click **Start Smart Report Studio.cmd** on Windows with Java 21 installed. Choose **New report** and try the [example files](SmartReportStudio/try-it).

This repository contains the expanded application. The Java and Angular source trees are not included. See the [Windows guide](SmartReportStudio/docs/windows.md) for startup options.

## Working with the expanded files

Under [BOOT-INF](SmartReportStudio/smart-report-expanded/BOOT-INF), open:

- [Report templates](SmartReportStudio/smart-report-expanded/BOOT-INF/classes/report) for FreeMarker layouts.
- [Web assets](SmartReportStudio/smart-report-expanded/BOOT-INF/classes/static) for HTML, CSS and compiled JavaScript.
- [Application configuration](SmartReportStudio/smart-report-expanded/BOOT-INF/classes/application.yaml) for Spring settings.

Restart after edits and refresh the browser. Keep the dependency JARs in lib. Backend .class files are compiled bytecode. For development in Java or TypeScript you need the original source project.

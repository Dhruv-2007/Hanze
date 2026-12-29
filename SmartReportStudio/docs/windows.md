# Smart Report Studio on Windows

Everything runs on your own PC. The app needs no internet, no account or login and no installation, and it sends nothing
anywhere.

## Use the app

You need Windows 10 or 11 (64-bit). If the folder has a `runtime` folder, that is all. Without it you also need Java 21 or
newer, for example Temurin from <https://adoptium.net> (let the installer set `JAVA_HOME` or add Java to `PATH`).

1. Right-click the downloaded ZIP, choose **Properties**, tick **Unblock** if it is there, then choose **Extract All**.
   Do not start the app from inside the ZIP.
2. Double-click `Start Smart Report Studio.cmd`. After a few seconds the browser opens <http://127.0.0.1:8082/>.
3. Keep the black window open while you work. Close it, or press Ctrl+C in it, to stop the app. After Ctrl+C Windows may
   ask "Terminate batch job (Y/N)?"; either answer is fine.

The files in `try-it` are made up; `try-it\README.txt` says what to try with each one.

**Another port.** If 8082 is in use, the window says so. Open PowerShell in the folder and run:

```powershell
& '.\Start Smart Report Studio.cmd' -Port 8090
```

`-NoBrowser` starts the app without opening the browser. Without the launcher, the app starts with:

```powershell
java -cp "smart-report-expanded/BOOT-INF/classes;smart-report-expanded/BOOT-INF/lib/*" eu.ecosphere.smartreport.SmartReportApplication --server.address=127.0.0.1 --server.port=8082
```

**Where your data stays.** The app only reads the files you choose and never changes them. Saved reports and templates are
kept in the folder `SmartReportStudio` in your home folder (`%USERPROFILE%\SmartReportStudio`):

- `reports` holds one folder per report, with your choices, copies of the files you chose and a small picture of the
  start of the report;
- `templates` holds one folder per template, with its layout, column choices and, when it was made from a report, a
  picture of the layout with the table values and graph labels blanked. Headings and names can still come from your data.

These are ordinary, unencrypted files. A report is saved as soon as it is made and after each change. **Delete** in the app
removes its folder. To keep the library elsewhere, start the app with:

```powershell
java -cp "smart-report-expanded/BOOT-INF/classes;smart-report-expanded/BOOT-INF/lib/*" eu.ecosphere.smartreport.SmartReportApplication --server.address=127.0.0.1 --server.port=8082 --smart-report.library.folder=D:\Reports\Library
```

While you work, the app also holds the data in memory, and drops it after a time without use or when it stops. An open
page sends its files again when that happens. While a PDF is being made, its page is in a private folder in `%TEMP%` that
is deleted straight afterwards. If the window is closed at that very moment, a `smart-report-...` folder can stay there;
you can delete it, and also any `tomcat...` folder, when the app is not running. Files you export (PDF, `.srg`,
`.mapping.json`) go to your browser's download folder. The browser itself remembers only whether you chose tiles or list.

**Warnings from Windows.** The launcher is not signed. If SmartScreen or "Open File - Security Warning" appears and you
trust the origin of the ZIP, choose **More info > Run anyway** or **Run**. The app accepts connections from this PC only,
so it needs no firewall permission; if Windows asks, choose **Cancel**. Some companies block scripts; the `java -cp`
command above then does the same job. With the bundled runtime, begin it with `.\runtime\bin\java.exe` instead of `java`.

**Uninstall.** Stop the app and delete its folder. To remove your saved reports and templates too, delete
`%USERPROFILE%\SmartReportStudio`. There are no services or registry entries.

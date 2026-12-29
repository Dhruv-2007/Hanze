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
java -jar smart-report.jar --server.port=8082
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
java -jar smart-report.jar --server.port=8082 --smart-report.library.folder=D:\Reports\Library
```

While you work, the app also holds the data in memory, and drops it after a time without use or when it stops. An open
page sends its files again when that happens. While a PDF is being made, its page is in a private folder in `%TEMP%` that
is deleted straight afterwards. If the window is closed at that very moment, a `smart-report-...` folder can stay there;
you can delete it, and also any `tomcat...` folder, when the app is not running. Files you export (PDF, `.srg`,
`.mapping.json`) go to your browser's download folder. The browser itself remembers only whether you chose tiles or list.

**Warnings from Windows.** The launcher is not signed. If SmartScreen or "Open File - Security Warning" appears and you
trust the origin of the ZIP, choose **More info > Run anyway** or **Run**. The app accepts connections from this PC only,
so it needs no firewall permission; if Windows asks, choose **Cancel**. Some companies block scripts; the `java -jar`
command above then does the same job. With the bundled runtime, begin it with `.\runtime\bin\java.exe` instead of `java`.

**Uninstall.** Stop the app and delete its folder. To remove your saved reports and templates too, delete
`%USERPROFILE%\SmartReportStudio`. There are no services or registry entries.

## Build the app

For a clean Windows PC. Only a JDK is needed; the build fetches Maven and Node itself.

1. Install Temurin **JDK** 21 (x64) from <https://adoptium.net> with the option to set `JAVA_HOME`.
2. Extract the source to a short path without spaces or special characters, for example `C:\smart-report-studio`. The
   Maven and npm start scripts do not support every character that the finished app does.
3. Open PowerShell in that folder and build. The first build needs the internet and takes several minutes:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File scripts\build.ps1
   ```

   `-SkipTests` leaves out the tests. The result is `target\smart-report.jar`. Stop a running app first, because Windows
   locks the JAR while it is in use.
4. Start it with the launcher in the source folder, or directly:

   ```powershell
   java -jar target\smart-report.jar --server.port=8082
   ```

5. Make the folder for users:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File scripts\package.ps1 -WithRuntime
   ```

   This gives `dist\SmartReportStudio-<version>` and a ZIP of it. Without `-WithRuntime` it is about half the size, but
   users need Java 21.

The build keeps downloads in `%USERPROFILE%\.m2` (Maven, libraries, Node) and in the npm cache
(`%LOCALAPPDATA%\npm-cache`). Later builds reuse them. Both can be deleted at any time.

**The bundled runtime.** `-WithRuntime` uses `jlink` to copy the needed Java modules from the building PC's JDK. The PDF
process uses the same runtime. It fits only the system it was made on, so make the Windows package on Windows x64.
Rebuild the package to pass on Java security updates.

**Why not jpackage.** It would add an `.exe`, and with WiX an installer. An unsigned `.exe` meets the same SmartScreen
warnings, and an installer brings updates and uninstalling to look after, while the app needs neither. A folder that can be
copied and deleted is enough. jpackage becomes worthwhile when a signing certificate and central software distribution exist.

## Try it on a Mac (test only)

`scripts/try-on-mac.sh` builds the JAR when it is missing or older than the source, starts it on port 8082 and opens the
browser. Options: `--port 8090`, `--no-open`, `--rebuild`. It uses `.tools/jdk` when present, otherwise `JAVA_HOME` or an
installed Java 21.

On the development Mac, `.tools` holds Temurin 21.0.13.1+2, Maven 3.9.16 and PowerShell 7.7.1, unpacked from the official
downloads after their checksums were verified. Nothing was installed system-wide. Git ignores the folder, no package
contains it, and it can be deleted.

## Check on a real Windows PC

The scripts were run with PowerShell 7 on a Mac and checked against the Windows PowerShell 5.1 rules of PSScriptAnalyzer.
A Mac cannot prove the following.

| Step | Expected result |
|---|---|
| Build on a clean PC as described above, in Windows PowerShell 5.1 | Ends with `Ready: ...\target\smart-report.jar` |
| Run `package.ps1 -WithRuntime` | `dist` has the folder and the ZIP; Explorer opens the ZIP and shows folders |
| Copy the ZIP to a PC without Java, extract it to `C:\Test\Büro & Söhne (1)` and double-click the launcher | The browser opens the app; no firewall question |
| Make a report from `try-it\river-survey.json` and save the PDF | The PDF opens and equals the preview |
| Stop the app, start it again and open that report under **Reports** | The report is there as it was; `%USERPROFILE%\SmartReportStudio` holds it |
| Make a report from `try-it\choir-festival.json` and save the PDF | Greek and Japanese text is readable |
| Look for `smart-report-*` in `%TEMP%` after saving | No such folder |
| Double-click the launcher a second time | Red message that port 8082 is in use; the window waits for a key |
| Close the window with X, then run `Get-NetTCPConnection -LocalPort 8082 -State Listen` | No connection is found and no `java.exe` is left in Task Manager |
| Start again and press Ctrl+C | The app stops; the port is free again |
| Rename `runtime` on the PC without Java and start | Message that Java 21 was not found, with the download address |
| Set `JAVA_HOME` to a Java 8 or 17 folder and start without `runtime` | Uses a newer Java from `PATH`, or names the version that is too old |
| Disconnect the network and repeat a report with a PDF | Works the same |

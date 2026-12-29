<#
.SYNOPSIS
Starts Smart Report Studio on this computer and opens it in the browser. Ctrl+C or closing the window stops it.
.PARAMETER Port
Port on 127.0.0.1.
.PARAMETER NoBrowser
Does not open the browser.
#>
[CmdletBinding()]
param(
    [ValidateRange(1, 65535)] [int] $Port = 8082,
    [switch] $NoBrowser
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'java.ps1')

$SecondsToStart = 120
$MillisecondsToStop = 10000

# In a distribution the JAR is next to the scripts folder, in the source tree it is in target.
function Find-JarFolder {
    $appFolder = Split-Path -Parent $PSScriptRoot
    foreach ($folder in @($appFolder, (Join-Path $appFolder 'target'))) {
        if (Test-Path -LiteralPath (Join-Path $folder 'smart-report.jar')) {
            return $folder
        }
    }
    throw "smart-report.jar was not found in $appFolder. In the source folder, run scripts\build.ps1 first."
}

function Assert-PortIsFree {
    $listeners = [System.Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties().GetActiveTcpListeners()
    if (@($listeners | Where-Object { $_.Port -eq $Port }).Count -gt 0) {
        throw "Port $Port is in use. If Smart Report Studio is already running, open $address in the browser. " +
            'Otherwise choose another port, for example -Port 8090.'
    }
    # Windows can also reserve a port without anyone listening.
    $probe = New-Object System.Net.Sockets.TcpListener ([System.Net.IPAddress]::Loopback, $Port)
    try {
        $probe.Start()
    } catch {
        throw "Port $Port cannot be used on this computer. Choose another port, for example -Port 8090."
    } finally {
        $probe.Stop()
    }
}

# The JAR is named relative to its folder because Java on Windows cannot read every letter in an argument.
function Start-App([string] $JavaFolder, [string] $JarFolder) {
    $start = New-Object System.Diagnostics.ProcessStartInfo
    $start.FileName = Get-JavaProgram $JavaFolder 'java'
    $start.Arguments = "-jar smart-report.jar --server.address=127.0.0.1 --server.port=$Port"
    $start.WorkingDirectory = $JarFolder
    $start.UseShellExecute = $false
    return [System.Diagnostics.Process]::Start($start)
}

function Test-Answer {
    try {
        $request = [System.Net.WebRequest]::Create($address)
        $request.Proxy = $null
        $request.Timeout = 2000
        $request.GetResponse().Close()
        return $true
    } catch {
        return $false
    }
}

function Wait-UntilReady([System.Diagnostics.Process] $App) {
    $waited = [System.Diagnostics.Stopwatch]::StartNew()
    while (-not (Test-Answer)) {
        if ($App.HasExited) {
            throw "The app stopped while starting (exit code $($App.ExitCode)). See the messages above."
        }
        if ($waited.Elapsed.TotalSeconds -gt $SecondsToStart) {
            throw "The app did not answer within $SecondsToStart seconds."
        }
        Start-Sleep -Milliseconds 300
    }
}

function Open-Browser {
    try {
        Start-Process $address
    } catch {
        Write-Host "The browser could not be opened. Open $address yourself."
    }
}

$address = "http://127.0.0.1:$Port/"
$app = $null
try {
    $jarFolder = Find-JarFolder
    $javaFolder = Find-JavaFolder -BundledFolder (Join-Path $jarFolder 'runtime')
    Assert-PortIsFree
    Write-Host 'Starting Smart Report Studio ...'
    $app = Start-App $javaFolder $jarFolder
    Wait-UntilReady $app
    Write-Host "Smart Report Studio is running at $address"
    Write-Host 'Keep this window open. Press Ctrl+C or close it to stop.'
    if (-not $NoBrowser) {
        Open-Browser
    }
    # Short waits let PowerShell react to Ctrl+C.
    while (-not $app.WaitForExit(500)) { }
    if ($app.ExitCode -ne 0) {
        throw "The app ended with exit code $($app.ExitCode)."
    }
} catch {
    Write-Host $_.Exception.Message -ForegroundColor Red
    exit 1
} finally {
    # Ctrl+C also reaches Java, which then needs a moment to clean up.
    if ($app -and -not $app.WaitForExit($MillisecondsToStop)) {
        $app.Kill()
    }
}

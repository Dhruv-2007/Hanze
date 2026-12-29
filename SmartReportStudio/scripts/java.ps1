# Finds a suitable Java. Shared by start.ps1, build.ps1 and package.ps1.

$MinimumJavaVersion = 21
$OnWindows = $env:OS -eq 'Windows_NT'
$ProgramSuffix = if ($OnWindows) { '.exe' } else { '' }

function Get-JavaProgram([string] $JavaFolder, [string] $Name) {
    return [System.IO.Path]::Combine($JavaFolder, 'bin', "$Name$ProgramSuffix")
}

# Runs "java -version" with all settings. Returns nothing when the program does not run.
function Get-JavaSetting([string] $Program) {
    $start = New-Object System.Diagnostics.ProcessStartInfo
    $start.FileName = $Program
    $start.Arguments = '-XshowSettings:properties -version'
    $start.UseShellExecute = $false
    $start.RedirectStandardError = $true
    try {
        $process = [System.Diagnostics.Process]::Start($start)
    } catch {
        return ''
    }
    $settings = $process.StandardError.ReadToEnd()
    $process.WaitForExit()
    return $settings
}

# 0 when there is no working Java in the folder. Java 8 calls itself 1.8.
function Get-JavaVersion([string] $JavaFolder) {
    if ((Get-JavaSetting (Get-JavaProgram $JavaFolder 'java')) -match 'java\.specification\.version = (?:1\.)?(\d+)') {
        return [int] $Matches[1]
    }
    return 0
}

# The java on PATH can be a shortcut, such as Oracle's "javapath" folder. Java itself knows its real folder.
function Get-JavaHome([string] $Program) {
    if ((Get-JavaSetting $Program) -match 'java\.home = ([^\r\n]+)') {
        return $Matches[1].Trim()
    }
    return Split-Path -Parent (Split-Path -Parent $Program)
}

# Returns the folder of the first Java that is new enough and has the requested program. Explains every refusal.
# BundledFolder is optional; Tool is 'java' for running and 'javac' or 'jlink' where a JDK is needed.
function Find-JavaFolder([string] $BundledFolder, [string] $Tool = 'java') {
    $candidates = @()
    if ($BundledFolder -and (Test-Path -LiteralPath $BundledFolder)) {
        $candidates += [pscustomobject]@{ Origin = 'The bundled runtime'; Folder = $BundledFolder }
    }
    if ($env:JAVA_HOME) {
        $candidates += [pscustomobject]@{ Origin = 'JAVA_HOME'; Folder = $env:JAVA_HOME.Trim('"') }
    }
    $onPath = Get-Command "java$ProgramSuffix" -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($onPath) {
        $candidates += [pscustomobject]@{ Origin = 'PATH'; Folder = Get-JavaHome $onPath.Path }
    }

    $refusals = @()
    foreach ($candidate in $candidates) {
        $version = Get-JavaVersion $candidate.Folder
        if ($version -eq 0) {
            $refusals += "$($candidate.Origin): there is no working Java in '$($candidate.Folder)'."
        } elseif ($version -lt $MinimumJavaVersion) {
            $refusals += "$($candidate.Origin): $($candidate.Folder) is Java $version."
        } elseif (-not (Test-Path -LiteralPath (Get-JavaProgram $candidate.Folder $Tool))) {
            $refusals += "$($candidate.Origin): $($candidate.Folder) has no $Tool; a full JDK is needed."
        } else {
            return $candidate.Folder
        }
    }
    if (-not $refusals) {
        $refusals += 'JAVA_HOME is not set and there is no java on PATH.'
    }
    $kind = if ($Tool -eq 'java') { 'Java' } else { 'A Java JDK' }
    throw ("$kind $MinimumJavaVersion or newer was not found.", ($refusals -join "`n"),
        "Install Temurin JDK $MinimumJavaVersion from https://adoptium.net, open a new window and try again.") -join "`n"
}

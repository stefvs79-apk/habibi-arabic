@echo off
setlocal
title Habibi by SvS Studios - 1-Click GitHub APK Deploy Agent
set "SVS_BAT_SELF=%~f0"
set "SVS_DROP_ZIP=%~1"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$code = (Get-Content -LiteralPath $env:SVS_BAT_SELF -Encoding UTF8 | Select-Object -Skip 8) -join [Environment]::NewLine; Invoke-Expression $code"
exit /b %ERRORLEVEL%
:: ===== POWERSHELL AGENT STARTS BELOW LINE 8 =====
$ErrorActionPreference = "Stop"
$RepoUrl    = "https://github.com/stefvs79-apk/habibi-arabic.git"
$ActionsUrl = "https://github.com/stefvs79-apk/habibi-arabic/actions"
$SyncRoot   = Join-Path $env:LOCALAPPDATA "SvS_Studios"
$RepoDir    = Join-Path $SyncRoot "habibi-arabic-sync"
$TempDir    = Join-Path $SyncRoot "habibi-zip-staging"

Write-Host ""
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host "  [SvS] Habibi by SvS Studios - 1-Click GitHub Deploy Agent" -ForegroundColor Yellow
Write-Host "  Target Repo: github.com/stefvs79-apk/habibi-arabic" -ForegroundColor DarkYellow
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host ""

function Pause-Exit([int]$Code = 0) {
    Write-Host ""
    Read-Host "Press Enter to close this window" | Out-Null
    exit $Code
}

function Find-GitExe {
    $cmd = Get-Command git.exe -ErrorAction SilentlyContinue
    if ($cmd -and (Test-Path -LiteralPath $cmd.Source)) { return $cmd.Source }
    $candidates = @(
        (Join-Path $env:ProgramFiles "Git\cmd\git.exe"),
        (Join-Path ${env:ProgramFiles(x86)} "Git\cmd\git.exe"),
        (Join-Path $env:LOCALAPPDATA "Programs\Git\cmd\git.exe")
    )
    foreach ($p in $candidates) {
        if ($p -and (Test-Path -LiteralPath $p)) { return $p }
    }
    return $null
}

try {
    # ------------------------------------------------------------------
    # STEP 1: Find the newest habibi_android_apk*.zip automatically
    # ------------------------------------------------------------------
    $TargetZip = $null
    if ($env:SVS_DROP_ZIP -and (Test-Path -LiteralPath $env:SVS_DROP_ZIP)) {
        $TargetZip = Get-Item -LiteralPath $env:SVS_DROP_ZIP
    } else {
        $SearchDirs = New-Object System.Collections.Generic.List[string]
        try {
            $shellDl = (New-Object -ComObject Shell.Application).NameSpace('shell:Downloads').Self.Path
            if ($shellDl -and (Test-Path -LiteralPath $shellDl)) { $SearchDirs.Add($shellDl) }
        } catch {}
        $stdDl = Join-Path $env:USERPROFILE "Downloads"
        if ((Test-Path -LiteralPath $stdDl) -and (-not $SearchDirs.Contains($stdDl))) { $SearchDirs.Add($stdDl) }
        $batDir = Split-Path -Parent $env:SVS_BAT_SELF
        if ($batDir -and (Test-Path -LiteralPath $batDir) -and (-not $SearchDirs.Contains($batDir))) { $SearchDirs.Add($batDir) }

        $foundZips = @()
        foreach ($dir in $SearchDirs) {
            $foundZips += Get-ChildItem -LiteralPath $dir -Filter "habibi_android_apk*.zip" -File -ErrorAction SilentlyContinue
        }
        if ($foundZips.Count -gt 0) {
            $TargetZip = ($foundZips | Sort-Object LastWriteTime -Descending)[0]
        }
    }

    if (-not $TargetZip) {
        Write-Host "[!] Could not find habibi_android_apk.zip in your Downloads folder." -ForegroundColor Red
        Write-Host "    1. Click Download on habibi_android_apk.zip in Gemini chat first." -ForegroundColor Gray
        Write-Host "    2. Then double-click this script again (or drag the .zip onto this icon)." -ForegroundColor Gray
        Pause-Exit 1
    }

    $sizeMb = [Math]::Round($TargetZip.Length / 1MB, 2)
    Write-Host ("[1/5] Found latest bundle: " + $TargetZip.Name + " (" + $sizeMb + " MB)") -ForegroundColor Cyan
    Write-Host ("      Downloaded: " + $TargetZip.LastWriteTime.ToString("yyyy-MM-dd HH:mm:ss")) -ForegroundColor Gray

    # ------------------------------------------------------------------
    # STEP 2: Verify or Auto-Install Git for Windows
    # ------------------------------------------------------------------
    $GitExe = Find-GitExe
    if (-not $GitExe) {
        Write-Host ""
        Write-Host "[!] Git for Windows is not installed on this PC yet." -ForegroundColor Yellow
        $wg = Get-Command winget.exe -ErrorAction SilentlyContinue
        if ($wg) {
            $ans = Read-Host "    Auto-install Git for Windows now (~30 seconds, one-time setup)? [Y/N]"
            if ($ans -match "^[Yy]") {
                Write-Host "    Installing Git for Windows via Windows Winget..." -ForegroundColor Cyan
                & winget.exe install --id Git.Git -e --source winget --accept-package-agreements --accept-source-agreements
                $GitExe = Find-GitExe
            }
        }
        if (-not $GitExe) {
            Write-Host "    Opening https://git-scm.com/download/win - install Git once, then re-run this icon." -ForegroundColor Yellow
            Start-Process "https://git-scm.com/download/win"
            Pause-Exit 1
        }
    }
    $gitDir = Split-Path -Parent $GitExe
    if ($env:PATH -notlike "*$gitDir*") { $env:PATH = "$gitDir;$env:PATH" }
    Write-Host ("[2/5] Git ready: " + $GitExe) -ForegroundColor Cyan

    # ------------------------------------------------------------------
    # STEP 3: Extract & Inspect Bundle Version
    # ------------------------------------------------------------------
    if (-not (Test-Path -LiteralPath $SyncRoot)) {
        New-Item -ItemType Directory -Path $SyncRoot -Force | Out-Null
    }
    if (Test-Path -LiteralPath $TempDir) {
        Remove-Item -LiteralPath $TempDir -Recurse -Force
    }
    New-Item -ItemType Directory -Path $TempDir -Force | Out-Null

    Add-Type -AssemblyName System.IO.Compression.FileSystem
    [System.IO.Compression.ZipFile]::ExtractToDirectory($TargetZip.FullName, $TempDir)

    $BundleRoot = Join-Path $TempDir "habibi_android_apk"
    if (-not (Test-Path -LiteralPath (Join-Path $BundleRoot "package.json"))) {
        if (Test-Path -LiteralPath (Join-Path $TempDir "package.json")) {
            $BundleRoot = $TempDir
        } else {
            throw "Extracted zip does not contain habibi_android_apk/package.json."
        }
    }

    $AppVersion = "latest"
    try {
        $pkgObj = Get-Content -LiteralPath (Join-Path $BundleRoot "package.json") -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($pkgObj.version) { $AppVersion = $pkgObj.version }
    } catch {}
    Write-Host ("[3/5] Unpacked Habibi v" + $AppVersion + " (including .github, www, assets & database)") -ForegroundColor Cyan

    # ------------------------------------------------------------------
    # STEP 4: Clone or Sync Local Staging Repo with GitHub
    # ------------------------------------------------------------------
    Write-Host "[4/5] Syncing with github.com/stefvs79-apk/habibi-arabic..." -ForegroundColor Cyan
    Write-Host "      (If a GitHub Sign-In window appears on first run, click 'Sign in with your browser')" -ForegroundColor DarkGray

    if (-not (Test-Path -LiteralPath (Join-Path $RepoDir ".git"))) {
        if (Test-Path -LiteralPath $RepoDir) { Remove-Item -LiteralPath $RepoDir -Recurse -Force }
        & $GitExe clone $RepoUrl $RepoDir
        if ($LASTEXITCODE -ne 0) { throw "git clone failed (check internet or GitHub sign-in)." }
    } else {
        & $GitExe -C $RepoDir fetch origin main
        if ($LASTEXITCODE -ne 0) { throw "git fetch failed (check internet connection)." }
        & $GitExe -C $RepoDir checkout -B main origin/main
        & $GitExe -C $RepoDir reset --hard origin/main
        & $GitExe -C $RepoDir clean -fd
    }

    # Ensure Git commit identity exists locally so fresh Windows installs never fail
    $curName = (& $GitExe -C $RepoDir config user.name) 2>$null
    if (-not $curName) { & $GitExe -C $RepoDir config user.name "SvS Studios" }
    $curMail = (& $GitExe -C $RepoDir config user.email) 2>$null
    if (-not $curMail) { & $GitExe -C $RepoDir config user.email "stefvs79-apk@users.noreply.github.com" }

    # Clean managed subfolders so renamed/removed assets never linger, while keeping .git & README.md
    foreach ($sub in @("www", "assets", "database", ".github")) {
        $targetSub = Join-Path $RepoDir $sub
        if (Test-Path -LiteralPath $targetSub) {
            Remove-Item -LiteralPath $targetSub -Recurse -Force
        }
    }

    # Copy all files and dot-folders (.github, .gitignore, etc.) into synced repo
    Get-ChildItem -LiteralPath $BundleRoot -Force | ForEach-Object {
        if ($_.Name -ne ".git") {
            Copy-Item -LiteralPath $_.FullName -Destination $RepoDir -Recurse -Force
        }
    }

    # ------------------------------------------------------------------
    # STEP 5: Commit, Push & Open GitHub Actions Build Page
    # ------------------------------------------------------------------
    & $GitExe -C $RepoDir add -A
    $pending = (& $GitExe -C $RepoDir status --porcelain)
    $stamp = (Get-Date).ToString("yyyy-MM-dd HH:mm")
    $commitMsg = "Deploy Habibi v$AppVersion by SvS Studios ($stamp)"

    if (-not $pending) {
        Write-Host ""
        Write-Host ("[i] GitHub already has the exact files from " + $TargetZip.Name + ".") -ForegroundColor Yellow
        $rebuild = Read-Host "    Trigger a fresh Android APK build on GitHub Actions anyway? [Y/N]"
        if ($rebuild -notmatch "^[Yy]") {
            Start-Process $ActionsUrl
            Pause-Exit 0
        }
        & $GitExe -C $RepoDir commit --allow-empty -m "$commitMsg [rebuild]"
    } else {
        & $GitExe -C $RepoDir commit -m $commitMsg
    }
    if ($LASTEXITCODE -ne 0) { throw "git commit failed." }

    Write-Host "[5/5] Pushing Habibi v$AppVersion to GitHub..." -ForegroundColor Cyan
    & $GitExe -C $RepoDir push -u origin main
    if ($LASTEXITCODE -ne 0) { throw "git push failed." }

    Write-Host ""
    Write-Host "================================================================" -ForegroundColor Green
    Write-Host ("  [SUCCESS] Habibi v" + $AppVersion + " uploaded to GitHub!") -ForegroundColor Green
    Write-Host "  Opening GitHub Actions now - your new APK will be ready in ~2 mins." -ForegroundColor Green
    Write-Host "================================================================" -ForegroundColor Green
    Start-Process $ActionsUrl
    Pause-Exit 0

} catch {
    Write-Host ""
    Write-Host ("[ERROR] " + $_.Exception.Message) -ForegroundColor Red
    Pause-Exit 1
}

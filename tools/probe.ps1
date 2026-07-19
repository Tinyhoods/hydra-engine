# probe.ps1 — Hydra Engine machine-state probe (READ-ONLY)
#
# Reports Layers 2 and 3 of the four-layer verify (HYDRA_LANE_START.md).
# Writes nothing. Installs nothing. Runs no engine code. Sends nothing anywhere.
#
# Run from the repo root:
#   powershell -ExecutionPolicy Bypass -File .\tools\probe.ps1
#
# Paste the whole output back to Claude, including anything that says NOT FOUND.
# A miss is an answer, not a failure.

$ErrorActionPreference = 'SilentlyContinue'

function Section($t) { Write-Host ""; Write-Host "===== $t =====" }

Write-Host "HYDRA PROBE  |  $(Get-Date -Format 'yyyy-MM-dd HH:mm')"

# ---------------------------------------------------------------- LAYER 1
Section "1  CODE IDENTITY  (does Claude's clone match this disk?)"
if (Test-Path ".git") {
    Write-Host ("branch : " + (git rev-parse --abbrev-ref HEAD))
    Write-Host ("HEAD   : " + (git rev-parse HEAD))
    Write-Host ("remote : " + (git config --get remote.origin.url))
    $dirty = git status --porcelain
    if ($dirty) {
        Write-Host "state  : DIRTY  <-- uncommitted work. Claude CANNOT see this."
        Write-Host "--- uncommitted / untracked (tracked by git's view) ---"
        $dirty
    } else {
        Write-Host "state  : CLEAN"
    }
    Write-Host ("ahead/behind origin : " + (git rev-list --left-right --count origin/HEAD...HEAD 2>$null))
    Write-Host "--- last 5 commits ---"
    git log --oneline -5
} else {
    Write-Host "NOT A GIT REPO - run this from C:\Hydra Engine"
}

# ---------------------------------------------------------------- LAYER 2
Section "2  DISK REALITY  (what git does NOT track)"
Write-Host "--- top-level ---"
Get-ChildItem -Force | Select-Object Name, Length, Mode | Format-Table -AutoSize

Write-Host "--- files git is ignoring (build output, assets) ---"
$ignored = git status --porcelain --ignored | Where-Object { $_ -like '!!*' }
if ($ignored) { $ignored | Select-Object -First 40 } else { Write-Host "none" }

Write-Host "--- ASSET MANIFEST (names + sizes only; bytes NEVER leave this machine) ---"
if (Test-Path "assets") {
    Get-ChildItem "assets" -Recurse -File |
        Select-Object @{n='file';e={$_.FullName.Replace((Get-Location).Path + '\','')}},
                      @{n='KB';e={[math]::Round($_.Length/1KB,1)}},
                      Extension |
        Sort-Object KB -Descending | Select-Object -First 40 | Format-Table -AutoSize
    $tot = (Get-ChildItem "assets" -Recurse -File | Measure-Object Length -Sum)
    Write-Host ("TOTAL: {0} files, {1:N1} MB" -f $tot.Count, ($tot.Sum/1MB))
} else {
    Write-Host "no assets\ folder yet"
}

Write-Host "--- build output present? ---"
if (Test-Path "build") {
    $b = (Get-ChildItem "build" -Recurse -File | Measure-Object Length -Sum)
    Write-Host ("build\ : {0} files, {1:N1} MB" -f $b.Count, ($b.Sum/1MB))
} else { Write-Host "no build\ folder (clean tree)" }

# ---------------------------------------------------------------- LAYER 3
Section "3  ENVIRONMENT"
Write-Host ("windows    : " + (Get-CimInstance Win32_OperatingSystem).Caption)
Write-Host ("powershell : " + $PSVersionTable.PSVersion.ToString())

function Tool($name, $exe, $args) {
    $c = Get-Command $exe -ErrorAction SilentlyContinue
    if (-not $c) { Write-Host ("{0,-10} : NOT FOUND (on THIS window's PATH)" -f $name); return }
    $v = (& $exe @args 2>&1 | Select-Object -First 1)
    Write-Host ("{0,-10} : {1}" -f $name, $v)
}
Tool "git"   "git"   @("--version")
Tool "cmake" "cmake" @("--version")
Tool "ninja" "ninja" @("--version")

$cl = Get-Command cl -ErrorAction SilentlyContinue
if ($cl) {
    Write-Host ("cl.exe     : " + ((cl 2>&1 | Select-Object -First 1)))
} else {
    Write-Host "cl.exe     : NOT FOUND  <-- normal unless the VS Dev Shell was launched in THIS window"
}

Write-Host "--- MSVC toolsets installed on disk ---"
$vswhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
if (Test-Path $vswhere) {
    $root = & $vswhere -latest -products * -property installationPath
    Write-Host ("VS root : " + $root)
    $t = Join-Path $root "VC\Tools\MSVC"
    if (Test-Path $t) { Get-ChildItem $t -Directory | Select-Object -Expand Name }
} else { Write-Host "vswhere NOT FOUND" }

Write-Host "--- Windows SDK ---"
$k = "${env:ProgramFiles(x86)}\Windows Kits\10\Include"
if (Test-Path $k) { Get-ChildItem $k -Directory | Select-Object -Expand Name } else { Write-Host "NONE" }

Write-Host "--- GPU ---"
$smi = Get-Command nvidia-smi -ErrorAction SilentlyContinue
if ($smi) {
    nvidia-smi --query-gpu=name,driver_version,memory.total,memory.used --format=csv,noheader
} else { Write-Host "nvidia-smi NOT FOUND" }

Write-Host ("--- free space on C: : {0:N1} GB ---" -f ((Get-PSDrive C).Free/1GB))

Section "PROBE COMPLETE  -  nothing was written, installed, or transmitted"

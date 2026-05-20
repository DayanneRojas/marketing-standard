#!/usr/bin/env pwsh
# Marketing-Standard Kit Installer (Windows / PowerShell)
#
# Uso (one-liner):
#   irm https://raw.githubusercontent.com/DayanneRojas/marketing-standard/main/install.ps1 | iex
#
# Uso con argumentos (descarga el script y luego ejecutalo):
#   iwr https://raw.githubusercontent.com/DayanneRojas/marketing-standard/main/install.ps1 -OutFile install.ps1
#   .\install.ps1 -Target C:\ruta\a\tu\proyecto
#   .\install.ps1 -Upgrade

[CmdletBinding()]
param(
    [string]$Target = ".",
    [switch]$Upgrade
)

$ErrorActionPreference = "Stop"

function Write-Info($msg) { Write-Host "[marketing-standard] $msg" -ForegroundColor Cyan }
function Write-Ok($msg)   { Write-Host "[OK] $msg" -ForegroundColor Green }
function Write-Warn($msg) { Write-Host "[WARN] $msg" -ForegroundColor Yellow }
function Write-Err($msg)  { Write-Host "[ERROR] $msg" -ForegroundColor Red }

Write-Host ""
Write-Host "=== Marketing-Standard Kit Installer (Windows) ===" -ForegroundColor Cyan
Write-Host ""

# --- Verificar prerrequisitos -----------------------------------------------

function Test-Command($name) {
    return [bool](Get-Command $name -ErrorAction SilentlyContinue)
}

if (-not (Test-Command node)) {
    Write-Err "Node.js no encontrado. Instalalo (v20+) desde https://nodejs.org"
    exit 1
}

# Validar version de Node
try {
    $nodeVerRaw = (node -v).Trim()           # ej "v20.10.0"
    $nodeMajor  = [int]($nodeVerRaw.TrimStart('v').Split('.')[0])
    if ($nodeMajor -lt 18) {
        Write-Warn "Node.js v$nodeMajor detectado. Se recomienda v20+."
    } else {
        Write-Ok "Node.js $nodeVerRaw"
    }
} catch {
    Write-Warn "No pude leer la version de Node.js"
}

if (-not (Test-Command git)) {
    Write-Err "Git no encontrado. Instala Git for Windows desde https://git-scm.com/download/win"
    exit 1
}
Write-Ok "Git disponible"

if (-not (Test-Command npm)) {
    Write-Err "npm no encontrado (normalmente viene con Node.js)"
    exit 1
}
Write-Ok "npm disponible"

# bash.exe es OBLIGATORIO porque el setup principal es bash.
# Git for Windows lo incluye en C:\Program Files\Git\bin\bash.exe
$bashCmd = Get-Command bash.exe -ErrorAction SilentlyContinue
if (-not $bashCmd) {
    Write-Err "bash.exe no encontrado."
    Write-Err "Marketing-Standard necesita Git Bash (incluido en Git for Windows)."
    Write-Err "Descargalo desde https://git-scm.com/download/win y reintenta."
    exit 1
}
Write-Ok "bash.exe encontrado en $($bashCmd.Source)"

# --- Resolver target dir ----------------------------------------------------

if (-not (Test-Path $Target)) {
    Write-Info "Creando directorio destino: $Target"
    New-Item -ItemType Directory -Path $Target -Force | Out-Null
}
$TargetAbs = (Resolve-Path $Target).Path
Write-Info "Target: $TargetAbs"
if ($Upgrade) { Write-Info "Modo: Upgrade" } else { Write-Info "Modo: Fresh install" }

# --- Clonar repo a temp dir -------------------------------------------------

$tempName = "marketing-standard-" + [System.Guid]::NewGuid().ToString("N").Substring(0,8)
$installDir = Join-Path $env:TEMP $tempName
New-Item -ItemType Directory -Path $installDir -Force | Out-Null

try {
    Write-Info "Descargando marketing-standard kit..."
    $repoUrl = "https://github.com/DayanneRojas/marketing-standard.git"
    $cloneDest = Join-Path $installDir "marketing-standard"

    # Forzar LF en checkout para que los .sh corran en Git Bash
    & git -c core.autocrlf=false clone --depth 1 --quiet $repoUrl $cloneDest
    if ($LASTEXITCODE -ne 0) {
        Write-Err "git clone fallo (exit $LASTEXITCODE). Verifica la URL del repo."
        exit 1
    }
    Write-Ok "Repositorio clonado"

    $setupScript = Join-Path $cloneDest "setup-marketing-standard.sh"
    if (-not (Test-Path $setupScript)) {
        Write-Err "No se encontro setup-marketing-standard.sh en el repo clonado"
        exit 1
    }

    # --- Convertir paths Windows -> formato Unix para bash -----------------
    # C:\Users\foo\proyecto  ->  /c/Users/foo/proyecto
    function Convert-ToUnixPath([string]$p) {
        $u = $p -replace '\\', '/'
        if ($u -match '^([A-Za-z]):(/.*)?$') {
            $drive = $matches[1].ToLower()
            $rest  = $matches[2]
            return "/$drive$rest"
        }
        return $u
    }

    $targetUnix = Convert-ToUnixPath $TargetAbs
    $setupUnix  = Convert-ToUnixPath $setupScript

    # --- Ejecutar setup via bash -------------------------------------------
    Write-Info "Ejecutando setup-marketing-standard.sh via Git Bash..."
    Write-Host ""

    $bashArgs = @($setupUnix, "--target", $targetUnix)
    if ($Upgrade) { $bashArgs += "--upgrade" }

    & bash.exe @bashArgs
    $setupExit = $LASTEXITCODE

    Write-Host ""
    if ($setupExit -ne 0) {
        Write-Err "El setup termino con codigo $setupExit"
        exit $setupExit
    }

    Write-Ok "Marketing-Standard Kit instalado correctamente"
    Write-Host ""
    Write-Info "Proximos pasos:"
    Write-Host "  1. Abre Claude Code en $TargetAbs"
    Write-Host "  2. Ejecuta /marketing-standard:init"
    Write-Host "  3. Llena docs/.marketing-standard/marca.md y avatar.md"
    Write-Host ""
}
finally {
    if (Test-Path $installDir) {
        Remove-Item -Recurse -Force $installDir -ErrorAction SilentlyContinue
    }
}

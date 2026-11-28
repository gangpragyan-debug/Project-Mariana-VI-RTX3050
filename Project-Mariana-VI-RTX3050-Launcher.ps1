# =======================================================================
#          PROJECT MARIANA: GTA VI - NVIDIA RTX 3050 6GB PROFILE
# Target: 40+ FPS Playable Gameplay (Series S 1080p Target)
# Hardware: AMD Ryzen 5 6600H | NVIDIA RTX 3050 6GB Laptop GPU | 16GB RAM
# =======================================================================
param(
    [bool]$SeriesS = $true,
    [ValidateSet('off', 'quality', 'balanced', 'performance')][string]$Dlss = 'performance',
    [bool]$FrameGen = $true,
    [bool]$Preload = $false,
    [hashtable]$More = @{}
)

$repo = "C:\VIctory-NVIDIA-main"
$exe = "C:\Users\rauta\Downloads\GTA6.Xbox.v1.0.2.1-CYBERLEEK\game_scarlett_master.exe"
$foxhound = Join-Path $repo "scripts\play-foxhound.ps1"

if (-not (Test-Path $exe)) {
    Write-Error "Game executable not found at $exe"
    exit 1
}

# Clear any lingering Series X / 1440p environment variables
Remove-Item Env:VICTORY_NATIVE_1440P -ErrorAction SilentlyContinue
Remove-Item Env:VICTORY_RENDER_1080P -ErrorAction SilentlyContinue

# Configure paths for DLSS, Streamline, and AMD FidelityFX
$env:VICTORY_STREAMLINE_DIR = "C:\Users\rauta\AppData\Local\victory\nvidia-sdk\Streamline\bin\x64"
$env:VICTORY_FIDELITYFX_DIR = "C:\Users\rauta\AppData\Local\victory\amd-fidelityfx"
$env:VICTORY_MFG_DIR = "C:\Users\rauta\AppData\Local\victory\mfg-unlocker"

# Atmosphere & Lighting Fixes (Crystal Clear Air, Contact Crease Shadows, Natural Specular)
$env:VICTORY_AMBIENT = '0.8'
$env:VICTORY_AMBIENT_ONCE = '1'
$env:VICTORY_AMBIENT_AIR = '0'
$env:VICTORY_AMBIENT_SHADE = '1.2,0.8'
$env:VICTORY_AMBIENT_SPECULAR = '1'
$env:VICTORY_EARLY_DEPTH = '1'

# Character, NPC & Outside Asset Streaming
$env:VICTORY_WC_NO_BACK = '0'
$env:VICTORY_THIN = '0'
$env:VICTORY_JOIN_PARTS = '1'
$env:VICTORY_ASYNC_SUBMIT = '1'
$env:VICTORY_SHOW_NEW_LATER = '0'
$env:VICTORY_LEAVE_OUT = ''
$env:VICTORY_TEXTURE_NO_WAIT = '0'
$env:VICTORY_TEXTURE_STAGE_MB = '256'
$env:VICTORY_BAKE_TEXTURES_MS = '5000'

# Stability & Relay Sequencing (Stage 2 Exact Sequencing - Prevents 0x887A0007 Crash)
$env:VICTORY_RELAY = '2'
$env:VICTORY_RELAY_COPY = '1'

# 40 FPS Performance Boosters
$env:VICTORY_WATER_LIGHT = '0'
$env:VICTORY_MFG_UNLOCKER = '1'
$env:VICTORY_MENU_S_RES = '540'
$env:VICTORY_MENU_FPS = '1000'

$params = @{
    Exe = $exe
    Build = 'release'
    Dlss = $Dlss
}
if ($SeriesS) {
    $params['SeriesS'] = [switch]::Present
}
if ($FrameGen) {
    $params['FrameGen'] = [switch]::Present
    $params['FgType'] = 'fsr'
}
if ($Preload) {
    $params['Preload'] = [switch]::Present
}
if ($More.Count -gt 0) {
    $params['More'] = $More
}

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " PROJECT MARIANA: Launching GTA VI (40 FPS Ultimate)" -ForegroundColor Green
Write-Host " Hardware: AMD Ryzen 5 6600H | RTX 3050 6GB | 16GB RAM" -ForegroundColor Yellow
Write-Host " Profile: $(if ($SeriesS) { 'Xbox Series S (1080p target, 540p internal, No RT)' } else { 'Xbox Series X' })" -ForegroundColor Yellow
Write-Host " Scaling: DLSS $Dlss + 2X FrameGen (FSR 3 / MFG)" -ForegroundColor Yellow
Write-Host " Lighting: Clear Atmosphere + Crease Shadows + Specular" -ForegroundColor Yellow
Write-Host " Streaming: 256MB/frame Texture Stage Budget" -ForegroundColor Yellow
Write-Host " Keys: F1 (Settings Menu), F3 (Stats Panel)" -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Cyan

Push-Location $repo
try {
    & $foxhound @params
} finally {
    Pop-Location
}
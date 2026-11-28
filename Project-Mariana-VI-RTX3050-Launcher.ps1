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

# Aggressive Outside Texture & Asset Streaming (96 upgrades/frame, 512MB stage, no wait)
$env:VICTORY_TEXTURE_STAGE_MB = '512'
$env:VICTORY_TEXTURE_STAGE_MS = '48'
$env:VICTORY_TEXTURE_CATCHUP = '1'
$env:VICTORY_TEXTURE_NO_WAIT = '1'
$env:VICTORY_TEXTURE_AWAY_MS = '0'
$env:VICTORY_TEXTURE_KEEP = '1'
$env:VICTORY_TEXTURE_ROOM_PERCENT = '82'
$env:VICTORY_WIDE_TEXTURES = '1'
$env:VICTORY_TABLED_TEXTURES = '1'
$env:VICTORY_TABLED_REREAD = '1'
$env:VICTORY_PRELUDE_UPLOADS = '1'
$env:VICTORY_PRELUDE_POOL = '1'
$env:VICTORY_BAKE_TEXTURES_MS = '8000'
$env:VICTORY_LEVELS_ON_DEMAND = '0'

# DirectStorage & Asset Placement Acceleration (Direct I/O, 6 Decompression Workers)
$env:VICTORY_DSTORAGE_STAGING_MB = '512'
$env:VICTORY_DSTORAGE_WORKERS = '6'
$env:VICTORY_DSTORAGE_IO = 'handles'
$env:VICTORY_STREAM_PRIORITY = '1'
$env:VICTORY_PLACED_ORDER = '1'
$env:VICTORY_THIN_THREADS = '6'
$env:VICTORY_UNDER_THREADS = '4'
$env:VICTORY_LAND_THREADS = '4'
$env:VICTORY_PIPELINE_WORKERS = '2'
$env:VICTORY_PROCESS_PRIORITY = 'above_normal'

# Character, NPC & Mesh Skinning Stability
$env:VICTORY_WC_NO_BACK = '0'
$env:VICTORY_THIN = '0'
$env:VICTORY_JOIN_PARTS = '1'
$env:VICTORY_ASYNC_SUBMIT = '1'
$env:VICTORY_SHOW_NEW_LATER = '0'
$env:VICTORY_LEAVE_OUT = ''

# Direct3D 12 Stability & Relay Sequencing (Stage 2 Exact Sequencing - Prevents 0x887A0007 Crash)
$env:VICTORY_RELAY = '2'
$env:VICTORY_RELAY_COPY = '1'
$env:VICTORY_WIDE_BACK = '1'
$env:VICTORY_CARD_STEPS = '2'
$env:VICTORY_CARD_AWAKE = '1'
$env:VICTORY_CARD_BUFFERS_MIN_KB = '64'
$env:VICTORY_INDIRECT_WINDOW = '1'
$env:VICTORY_INDIRECT_BATCH = '2'
$env:VICTORY_UPLOAD_AHEAD = '1'
$env:VICTORY_SHOW_AFTER = '1'
$env:VICTORY_MAP_THREADS = '1'
$env:VICTORY_JOIN_COPIES = '1'

# 40 FPS Fast Render & Throughput Boosters Outdoors
$env:VICTORY_WATER_LIGHT = '0'
$env:VICTORY_MFG_UNLOCKER = '1'
$env:VICTORY_MENU_S_RES = '540'
$env:VICTORY_MENU_FPS = '1000'

# Advanced 6GB VRAM Memory Management & Suballocator Packing
$env:VICTORY_VRAM_BUDGET_MB = '5120'
$env:VICTORY_CARD_ACCOUNTING = '1'
$env:VICTORY_SOFT_VIEWS = 'copies'
$env:VICTORY_SLOT_EVICT = '1'
$env:VICTORY_SLOT_EVICT_PERCENT = '80'
$env:VICTORY_ALLOCATOR_TRIM = '1'
$env:VICTORY_ALLOCATOR_TRIM_S = '10'
$env:VICTORY_BUDGET_PACK = '1'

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
Write-Host " Streaming: 96 Tex Upgrades/Frame | 512MB Staging Pool | DirectStorage" -ForegroundColor Yellow
Write-Host " Memory: 5120MB VRAM Cap | LRU Eviction | Suballocator Trim" -ForegroundColor Yellow
Write-Host " Render: Early-Z Rejection | Stage 2 Relay | Clear Atmosphere" -ForegroundColor Yellow
Write-Host " Keys: F1 (Settings Menu), F3 (Stats Panel)" -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Cyan

Push-Location $repo
try {
    & $foxhound @params
} finally {
    Pop-Location
}

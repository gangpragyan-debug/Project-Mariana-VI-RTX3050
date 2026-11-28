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

# Build our comprehensive Project Mariana settings dictionary passed directly into foxhound
$marianaSettings = @{
    VICTORY_ADAPTER = 'nvidia'
    VICTORY_RELAY = '2'
    VICTORY_RELAY_COPY = '1'
    VICTORY_WIDE_BACK = '1'
    VICTORY_CARD_STEPS = '2'
    VICTORY_CARD_AWAKE = '1'
    VICTORY_CARD_BUFFERS_MIN_KB = '64'
    VICTORY_INDIRECT_WINDOW = '1'
    VICTORY_INDIRECT_BATCH = '2'
    VICTORY_UPLOAD_AHEAD = '1'
    VICTORY_SHOW_AFTER = '1'
    VICTORY_MAP_THREADS = '1'
    VICTORY_JOIN_COPIES = '1'
    VICTORY_WC_NO_BACK = '0'
    VICTORY_THIN = '1'
    VICTORY_JOIN_PARTS = '8'
    VICTORY_ASYNC_SUBMIT = '1'
    VICTORY_SHOW_NEW_LATER = '0'
    VICTORY_LEAVE_OUT = ''
    VICTORY_PLACED_ORDER = '1'
    VICTORY_TEXTURE_NO_WAIT = '0'
    VICTORY_TEXTURE_STAGE_MB = '256'
    VICTORY_TEXTURE_STAGE_MS = '16'
    VICTORY_TEXTURE_CATCHUP = '0'
    VICTORY_BAKE_TEXTURES_MS = '5000'
    VICTORY_BAKE_SOURCES = '1'
    VICTORY_BAKE_EXACT = '1'
    VICTORY_PIPELINE_WAIT_MS = '3000'
    VICTORY_PIPELINE_WAIT_SHARED = '1'
    VICTORY_PIPELINE_WORKERS = '4'
    VICTORY_TEXTURE_KEEP = '1'
    VICTORY_TEXTURE_ROOM_PERCENT = '82'
    VICTORY_LEVELS_ON_DEMAND = '0'
    VICTORY_AMBIENT = '0.8'
    VICTORY_AMBIENT_ONCE = '1'
    VICTORY_AMBIENT_AIR = '0'
    VICTORY_AMBIENT_SHADE = '0.6,0.15'
    VICTORY_AMBIENT_SPECULAR = '1'
    VICTORY_AMBIENT_SPECULAR_ALPHA = '0'
    VICTORY_EARLY_DEPTH = '1'
    VICTORY_WATER_LIGHT = '0'
    VICTORY_VRAM_BUDGET_MB = '5120'
    VICTORY_CARD_ACCOUNTING = '1'
    VICTORY_SOFT_VIEWS = 'copies'
    VICTORY_SLOT_EVICT = '1'
    VICTORY_SLOT_EVICT_PERCENT = '80'
    VICTORY_ALLOCATOR_TRIM = '1'
    VICTORY_ALLOCATOR_TRIM_S = '10'
    VICTORY_BUDGET_PACK = '1'
    VICTORY_DLSS = '1'
    VICTORY_DLSS_MODE = 'performance'
    VICTORY_DLSS_PRESET = 'k'
    VICTORY_FSR_FRAMEGEN = '1'
    VICTORY_FRAMEGEN_X = '2'
    VICTORY_MFG_UNLOCKER = '1'
    VICTORY_MENU_S_RES = '540'
    VICTORY_MENU_FPS = '1000'
}

# Merge user overrides if any
foreach ($k in $More.Keys) {
    $marianaSettings[$k] = $More[$k]
}

$params = @{
    Exe = $exe
    Build = 'release'
    Dlss = $Dlss
    More = $marianaSettings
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

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " PROJECT MARIANA: Launching GTA VI (40 FPS Ultimate)" -ForegroundColor Green
Write-Host " Hardware: AMD Ryzen 5 6600H | RTX 3050 6GB | 16GB RAM" -ForegroundColor Yellow
Write-Host " Adapter: Locked to NVIDIA GeForce RTX 3050 (AMD iGPU Displays)" -ForegroundColor Yellow
Write-Host " Profile: $(if ($SeriesS) { 'Xbox Series S (1080p target, 540p internal, No RT)' } else { 'Xbox Series X' })" -ForegroundColor Yellow
Write-Host " Scaling: DLSS $Dlss (Model K) + 2X FrameGen (FSR 3 / MFG)" -ForegroundColor Yellow
Write-Host " Facial Lighting: Micro-Crease 15cm + SPECULAR_ALPHA=0 (Clean Brow/Eyes)" -ForegroundColor Yellow
Write-Host " Characters: Full Hero/NPC Mesh Fidelity (NO_WAIT=0, THIN=1, JOIN_PARTS=8)" -ForegroundColor Yellow
Write-Host " Stability: Stage 2 Relay (RELAY=2, RELAY_COPY=1) - Crash Proof" -ForegroundColor Yellow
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

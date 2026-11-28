@echo off
setlocal enabledelayedexpansion

echo =======================================================================
echo          PROJECT MARIANA: GTA VI - NVIDIA RTX 3050 6GB PROFILE
echo  Target: 40+ FPS Playable Gameplay (Series S 1080p Ultra-Optimized)
echo  Hardware: AMD Ryzen 5 6600H ^| NVIDIA RTX 3050 6GB Laptop GPU ^| 16GB RAM
echo  Graphics: DLSS Performance (540p -^> 1080p) + 2X FSR 3 / MFG Frame Gen
echo  Streaming: 96 Texture Upgrades/Frame, 512MB Staging Pool, DirectStorage
echo  Memory: 5120MB VRAM Cap, LRU Descriptor Eviction, Suballocator Trim
echo  Render: Early-Z Rejection, Stage 2 Relay, Zero Fog, Indirect Batching
echo  Keys: F1 (Settings Menu), F3 (Stats Panel)
echo =======================================================================

cd /d "C:\VIctory-NVIDIA-main"

:: 1. External SDK Directories for DLSS & FSR 3
set "VICTORY_STREAMLINE_DIR=C:\Users\rauta\AppData\Local\victory\nvidia-sdk\Streamline\bin\x64"
set "VICTORY_FIDELITYFX_DIR=C:\Users\rauta\AppData\Local\victory\amd-fidelityfx"
set "VICTORY_MFG_DIR=C:\Users\rauta\AppData\Local\victory\mfg-unlocker"

:: 2. Outside World Lighting & Atmosphere (Natural, Crystal Clear, Contact Crease Shadows)
set VICTORY_AMBIENT=0.8
set VICTORY_AMBIENT_ONCE=1
set VICTORY_AMBIENT_AIR=0
set VICTORY_AMBIENT_SHADE=1.2,0.8
set VICTORY_AMBIENT_SPECULAR=1
set VICTORY_EARLY_DEPTH=1

:: 3. Aggressive Outside Texture & Asset Streaming (96 upgrades/frame, 512MB stage, no wait)
set VICTORY_TEXTURE_STAGE_MB=512
set VICTORY_TEXTURE_STAGE_MS=48
set VICTORY_TEXTURE_CATCHUP=1
set VICTORY_TEXTURE_NO_WAIT=1
set VICTORY_TEXTURE_AWAY_MS=0
set VICTORY_TEXTURE_KEEP=1
set VICTORY_TEXTURE_ROOM_PERCENT=82
set VICTORY_WIDE_TEXTURES=1
set VICTORY_TABLED_TEXTURES=1
set VICTORY_TABLED_REREAD=1
set VICTORY_PRELUDE_UPLOADS=1
set VICTORY_PRELUDE_POOL=1
set VICTORY_BAKE_TEXTURES_MS=8000
set VICTORY_LEVELS_ON_DEMAND=0

:: 4. DirectStorage & Asset Placement Acceleration (Direct I/O, 6 Decompression Workers)
set VICTORY_DSTORAGE_STAGING_MB=512
set VICTORY_DSTORAGE_WORKERS=6
set VICTORY_DSTORAGE_IO=handles
set VICTORY_STREAM_PRIORITY=1
set VICTORY_PLACED_ORDER=1
set VICTORY_THIN_THREADS=6
set VICTORY_UNDER_THREADS=4
set VICTORY_LAND_THREADS=4
set VICTORY_PIPELINE_WORKERS=2
set VICTORY_PROCESS_PRIORITY=above_normal

:: 5. Character, NPC & Mesh Skinning Stability
set VICTORY_WC_NO_BACK=0
set VICTORY_THIN=0
set VICTORY_JOIN_PARTS=1
set VICTORY_ASYNC_SUBMIT=1
set VICTORY_SHOW_NEW_LATER=0
set VICTORY_LEAVE_OUT=

:: 6. Direct3D 12 Stability & Relay Sequencing (Stage 2 Exact Sequencing - Prevents 0x887A0007 Crash)
set VICTORY_RELAY=2
set VICTORY_RELAY_COPY=1
set VICTORY_WIDE_BACK=1
set VICTORY_CARD_STEPS=2
set VICTORY_CARD_AWAKE=1
set VICTORY_CARD_BUFFERS_MIN_KB=64
set VICTORY_INDIRECT_WINDOW=1
set VICTORY_INDIRECT_BATCH=2
set VICTORY_UPLOAD_AHEAD=1
set VICTORY_SHOW_AFTER=1
set VICTORY_MAP_THREADS=1
set VICTORY_JOIN_COPIES=1

:: 7. Fast Render & Throughput Boosters (Saves ~15ms GPU Render Time per Frame Outdoors)
set VICTORY_WATER_LIGHT=0

:: 8. DLSS Super Resolution (Tensor Core 540p -> 1080p SDR)
set VICTORY_DLSS=1
set VICTORY_DLSS_MODE=performance
set VICTORY_MENU_S_RES=540

:: 9. Frame Generation (FSR 3 / MFG Optical Flow for 2X Display FPS - Target: 40+ FPS)
set VICTORY_FSR_FRAMEGEN=1
set VICTORY_FRAMEGEN_X=2
set VICTORY_MFG_UNLOCKER=1

:: 10. Advanced 6GB VRAM Memory Management & Suballocator Packing
set VICTORY_VRAM_BUDGET_MB=5120
set VICTORY_CARD_ACCOUNTING=1
set VICTORY_SOFT_VIEWS=copies
set VICTORY_SLOT_EVICT=1
set VICTORY_SLOT_EVICT_PERCENT=80
set VICTORY_ALLOCATOR_TRIM=1
set VICTORY_ALLOCATOR_TRIM_S=10
set VICTORY_BUDGET_PACK=1

:: 11. Console Profile & Execution
set VICTORY_NATIVE_1440P=
set VICTORY_RENDER_1080P=
set VICTORY_MENU_CONSOLE=series-s
set VICTORY_MENU_FPS=1000

echo Starting executable with Project Mariana 40 FPS Profile...
.\target\release\victory.exe run "C:\Users\rauta\Downloads\GTA6.Xbox.v1.0.2.1-CYBERLEEK\game_scarlett_master.exe" --console series-s --execute

endlocal

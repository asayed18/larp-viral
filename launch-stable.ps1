# Stable config (2026-12-09): defaults in settings.ini + DLSS path only.
# No FG, no RT env override (auto), no texture/stream/cap overrides.
# Shadows stable, no flicker observed with this combination.
$env:LARP_GAME_DIR = 'H:\Grand Theft Auto VI\game'
$env:LARP_SHADER_REPLACE = 'C:\Users\ahmed\VIral\target\shader-replace'
$env:LARP_DISPLAY_MODE = 'borderless'
$env:LARP_DLSS_PATH = 'E:\GhostOfTsushima'
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$out = "$env:LOCALAPPDATA\larp\logs\stable-$stamp.out.log"
$err = "$env:LOCALAPPDATA\larp\logs\stable-$stamp.err.log"
$game = 'H:\Grand Theft Auto VI\game\game_scarlett_master.exe'
$p = Start-Process -FilePath 'C:\Users\ahmed\VIral\target\release\larp.exe' `
    -ArgumentList 'run', ('"{0}"' -f $game), '--execute' `
    -WorkingDirectory 'C:\Users\ahmed\VIral' `
    -RedirectStandardOutput $out -RedirectStandardError $err -PassThru
"PID=$($p.Id) OUT=$out ERR=$err"

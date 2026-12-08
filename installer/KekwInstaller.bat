<# :
@echo off
rem ==================================================================
rem  KekwSoundBoard installer / updater. Just double-click this file.
rem  Run it again any time to update to the newest version.
rem  The rest of this file is a PowerShell script (readable as text).
rem ==================================================================
title KekwSoundBoard installer
set "KEKW_SELF=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -STA -Command "iex ([IO.File]::ReadAllText($env:KEKW_SELF))"
if errorlevel 1 pause
exit /b
#>

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.IO.Compression.FileSystem

$Addon   = 'KekwSoundBoard'
$ZipUrl  = 'https://github.com/Pumpelgit/KekwSoundBoard/releases/latest/download/KekwSoundBoard.zip'
$Flavors = @('_forever_')   # only install into the _forever_ game version (never _retail_)
$Title   = 'KekwSoundBoard'
# Remembers the WoW folder picked the first time, so later runs don't ask.
$SaveFile = Join-Path $env:APPDATA 'KekwSoundBoard\wow_folder.txt'

function Say([string]$en, [string]$es) {
    Write-Host $en
    if ($es) { Write-Host "  $es" -ForegroundColor DarkGray }
}

function Popup([string]$text, [string]$icon) {
    if ($env:KEKW_QUIET) { return }   # used for testing
    $owner = New-Object System.Windows.Forms.Form
    $owner.TopMost = $true
    [void][System.Windows.Forms.MessageBox]::Show($owner, $text, $Title, 'OK', $icon)
    $owner.Dispose()
}

# Turns any path inside a WoW install (Wow.exe, _retail_, Interface\AddOns...)
# into the WoW root folder, the one that holds _forever_.
function Get-WowRoot([string]$p) {
    if (-not $p) { return $null }
    $p = $p.Trim().Trim('"').Replace('/', '\').TrimEnd('\')
    if ($p -match '^[A-Za-z]:$') { $p += '\' }
    try {
        if (Test-Path -LiteralPath $p -PathType Leaf) { $p = Split-Path -Parent $p }
        if (-not (Test-Path -LiteralPath $p -PathType Container)) { return $null }
        $dir = Get-Item -LiteralPath $p
    } catch { return $null }
    for ($i = 0; $i -lt 5 -and $dir; $i++) {
        foreach ($f in $Flavors) {
            if (Test-Path -LiteralPath (Join-Path $dir.FullName $f) -PathType Container) { return $dir.FullName.TrimEnd('\') }
        }
        $dir = $dir.Parent
    }
    return $null
}

function Find-WowRoots {
    $cands = New-Object System.Collections.Generic.List[string]

    # 1. Registry (set by the Battle.net installer)
    foreach ($k in 'HKLM:\SOFTWARE\WOW6432Node\Blizzard Entertainment\World of Warcraft',
                   'HKLM:\SOFTWARE\Blizzard Entertainment\World of Warcraft',
                   'HKCU:\SOFTWARE\Blizzard Entertainment\World of Warcraft') {
        try {
            $v = Get-ItemProperty -LiteralPath $k -ErrorAction Stop
            foreach ($n in 'InstallPath', 'GamePath') { if ($v.$n) { $cands.Add([string]$v.$n) } }
        } catch {}
    }
    foreach ($u in 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
                   'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*') {
        try {
            Get-ItemProperty -Path $u -ErrorAction SilentlyContinue |
                Where-Object { $_.DisplayName -like 'World of Warcraft*' -and $_.InstallLocation } |
                ForEach-Object { $cands.Add([string]$_.InstallLocation) }
        } catch {}
    }

    # 2. Battle.net's own list of installed games
    $db = Join-Path $env:ProgramData 'Battle.net\Agent\product.db'
    if (Test-Path -LiteralPath $db) {
        try {
            $txt = [Text.Encoding]::UTF8.GetString([IO.File]::ReadAllBytes($db))
            foreach ($m in [regex]::Matches($txt, '[A-Za-z]:[\\/][^\x00-\x1f"<>|*?]{0,200}?World of Warcraft')) { $cands.Add($m.Value) }
        } catch {}
    }

    # 3. Usual folders on every hard drive
    $rel = 'World of Warcraft', 'Program Files (x86)\World of Warcraft', 'Program Files\World of Warcraft',
           'Games\World of Warcraft', 'Juegos\World of Warcraft', 'Blizzard\World of Warcraft',
           'Games\Blizzard\World of Warcraft', 'Blizzard Games\World of Warcraft',
           'Battle.net\World of Warcraft', 'Program Files (x86)\Battle.net\World of Warcraft'
    foreach ($d in [IO.DriveInfo]::GetDrives()) {
        try { if ($d.DriveType -ne 'Fixed' -or -not $d.IsReady) { continue } } catch { continue }
        foreach ($r in $rel) { $cands.Add((Join-Path $d.RootDirectory.FullName $r)) }
    }

    $roots = @()
    foreach ($c in $cands) {
        $root = Get-WowRoot $c
        if ($root -and -not ($roots -contains $root)) { $roots += $root }
    }
    return ,$roots
}

function Ask-WowFolder([string]$start) {
    if ($env:KEKW_QUIET) { return $start }   # testing: take the detected folder
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = "Pick your 'World of Warcraft' folder (the one with _forever_ inside), then click OK.`n" +
                       "Elige tu carpeta 'World of Warcraft' (la que tiene _forever_ dentro) y pulsa Aceptar."
    $dlg.ShowNewFolderButton = $false
    if ($start) { $dlg.SelectedPath = $start }
    $owner = New-Object System.Windows.Forms.Form
    $owner.TopMost = $true
    $ok = $dlg.ShowDialog($owner)
    $owner.Dispose()
    if ($ok -ne 'OK') { return $null }
    return $dlg.SelectedPath
}

function Get-TocVersion([string]$dir) {
    $toc = Join-Path $dir "$Addon.toc"
    if (-not (Test-Path -LiteralPath $toc)) { return $null }
    $line = Get-Content -LiteralPath $toc | Where-Object { $_ -match '^## Version:' } | Select-Object -First 1
    if ($line) { return ($line -replace '^## Version:\s*', '').Trim() }
    return 'unknown'
}

$tmp = $null
try {
    Write-Host ''
    Say 'KekwSoundBoard installer' 'Instalador de KekwSoundBoard'
    Write-Host ''

    # --- Find WoW -----------------------------------------------------
    Say 'Looking for World of Warcraft...' 'Buscando World of Warcraft...'
    # Use the folder saved from last time if it's still there; otherwise ask,
    # pre-selecting the folder we found, if any.
    $root = $null
    if (Test-Path -LiteralPath $SaveFile) {
        try { $root = Get-WowRoot ((Get-Content -LiteralPath $SaveFile -Raw).Trim()) } catch {}
        if ($root) { Say "  using saved folder: $root" 'usando la carpeta guardada' }
    }
    if (-not $root) {
        $found = Find-WowRoots
        if ($found.Count -gt 0) { Say "  found: $($found[0])" 'encontrado' }
        Say 'Choose your World of Warcraft folder in the window that opens.' 'Elige tu carpeta de World of Warcraft en la ventana que se abre.'
        $start = $null
        if ($found.Count -gt 0) { $start = $found[0] }
        $picked = Ask-WowFolder $start
        if (-not $picked) { throw "No folder chosen. Nothing was installed.`nNo elegiste carpeta. No se instaló nada." }
        $root = Get-WowRoot $picked
        if (-not $root) {
            throw "That folder has no _forever_ folder inside, so KekwSoundBoard can't be installed there:`n$picked`n`n" +
                  "Esa carpeta no tiene la carpeta _forever_ dentro, así que no se puede instalar KekwSoundBoard ahí."
        }
    }
    $roots = @($root)
    $targets = @()
    foreach ($r in $roots) {
        foreach ($f in $Flavors) {
            $fd = Join-Path $r $f
            if (Test-Path -LiteralPath $fd -PathType Container) { $targets += (Join-Path $fd 'Interface\AddOns') }
        }
    }
    foreach ($t in $targets) { Say "  AddOns: $t" }

    # --- Download the latest release ---------------------------------
    Say 'Downloading the newest version...' 'Descargando la versión más nueva...'
    $tmp = Join-Path ([IO.Path]::GetTempPath()) ('kekw_' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $tmp | Out-Null
    $zip = Join-Path $tmp 'KekwSoundBoard.zip'
    try {
        (New-Object Net.WebClient).DownloadFile($ZipUrl, $zip)
    } catch {
        throw "Download failed. Check your internet connection and try again.`nFalló la descarga. Revisa tu conexión a internet y vuelve a intentarlo.`n`n($($_.Exception.Message))"
    }
    $unz = Join-Path $tmp 'x'
    [IO.Compression.ZipFile]::ExtractToDirectory($zip, $unz)
    $src = Join-Path $unz $Addon
    $newVer = Get-TocVersion $src
    if (-not $newVer) { throw "The downloaded file looks wrong. Try again later.`nEl archivo descargado parece incorrecto. Inténtalo más tarde." }

    # --- Install into each game version ------------------------------
    $done = @(); $skipped = @(); $oldVers = @()
    foreach ($t in $targets) {
        $dest = Join-Path $t $Addon
        if (Test-Path -LiteralPath (Join-Path $dest '.git')) {
            # A developer's git checkout: leave it alone.
            $skipped += $dest
            continue
        }
        $old = Get-TocVersion $dest
        if ($old) { $oldVers += $old }
        New-Item -ItemType Directory -Force -Path $t | Out-Null
        $stage = Join-Path $t "$Addon.kekw-new"
        if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
        Copy-Item -LiteralPath $src -Destination $stage -Recurse
        try {
            if (Test-Path -LiteralPath $dest) { Remove-Item -LiteralPath $dest -Recurse -Force }
            Rename-Item -LiteralPath $stage -NewName $Addon
        } catch {
            if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force -ErrorAction SilentlyContinue }
            throw "Could not replace the old addon in:`n$dest`nClose WoW and try again.`n`nNo pude reemplazar el addon viejo. Cierra WoW y vuelve a intentarlo.`n`n($($_.Exception.Message))"
        }
        $done += $dest
        Say "  installed: $dest" 
    }

    # Remember the folder for next time (not needed for the install itself).
    try {
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $SaveFile) | Out-Null
        Set-Content -LiteralPath $SaveFile -Value $root
    } catch {}

    if ($done.Count -eq 0 -and $skipped.Count -gt 0) {
        $msg = "KekwSoundBoard is managed by git here, so I left it alone:`n" + ($skipped -join "`n") +
               "`n`nUse 'git pull' to update it."
        Say $msg
        Popup $msg 'Information'
        exit 0
    }

    $wowOpen = @(Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.ProcessName -like 'Wow*' }).Count -gt 0
    $from = ''
    $prev = @($oldVers | Select-Object -Unique)
    if ($prev.Count -gt 0) { $from = " (was / antes: $($prev -join ', '))" }

    $msg = "KekwSoundBoard $newVer is installed!$from`n" +
           "¡KekwSoundBoard $newVer está instalado!`n`n"
    if ($wowOpen) {
        $msg += "WoW is open: close it completely and start it again so the new sounds load.`n" +
                "WoW está abierto: ciérralo del todo y vuelve a abrirlo para cargar los sonidos nuevos.`n`n"
    }
    $msg += "In game, type /kekw ui to see all the sounds.`nEn el juego, escribe /kekw ui para ver todos los sonidos.`n`n" +
            "Run this file again any time to update.`nVuelve a abrir este archivo cuando quieras para actualizar."
    Write-Host ''
    Write-Host $msg -ForegroundColor Green
    Popup $msg 'Information'
    exit 0
}
catch {
    $err = $_.Exception.Message
    Write-Host ''
    Write-Host $err -ForegroundColor Red
    Popup ("Something went wrong / Algo salió mal:`n`n$err`n`n" +
           "Send a screenshot of this to whoever gave you the installer.`n" +
           "Manda una captura de esto a quien te pasó el instalador.") 'Error'
    exit 1
}
finally {
    if ($tmp -and (Test-Path -LiteralPath $tmp)) { Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue }
}

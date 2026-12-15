# ══════════════════════════════════════════════════════════════════════════
# 🚀 OTTIMIZZA PC PRO - PowerShell Tool
# Esegui con: irm https://githubusercontent.com | iex
# ══════════════════════════════════════════════════════════════════════════

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$Host.UI.RawUI.WindowTitle = "OTTIMIZZA PC PRO - by Mohammed Bao"

# 1. Controllo privilegi di Amministratore (Compatibile anche con iex)
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "`n  [!] Questo script richiede i privilegi di Amministratore!" -ForegroundColor Red
    Write-Host "  [i] Chiudi, apri PowerShell come Amministratore e rilancia il comando.`n" -ForegroundColor Yellow
    Pause
    exit
}

# Funzioni di supporto per la grafica
function Write-Banner {
    param([string]$Title)
    Clear-Host
    Write-Host "╔══════════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║                   🚀 OTTIMIZZA PC PRO - SYSTEM TOOL                  ║" -ForegroundColor White
    Write-Host "║                          by Mohammed Bao                             ║" -ForegroundColor DarkCyan
    Write-Host "╠══════════════════════════════════════════════════════════════════════╣" -ForegroundColor Cyan
    
    $os = Get-CimInstance Win32_OperatingSystem
    $ramUsed = [math]::Round(($os.TotalVisibleMemorySize - $os.FreePhysicalMemory) / 1MB, 1)
    $ramTotal = [math]::Round($os.TotalVisibleMemorySize / 1MB, 1)
    $disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
    $diskFree = [math]::Round($disk.FreeSpace / 1GB, 1)
    
    $statusLine = " PC: $env:COMPUTERNAME | RAM: $ramUsed/$ramTotal GB | Spazio C:: $diskFree GB liberi"
    Write-Host ("║ {0,-68} ║" -f $statusLine) -ForegroundColor Gray
    Write-Host "╚══════════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
    
    if ($Title) {
        Write-Host "`n  ▶ $Title" -ForegroundColor Yellow
        Write-Host "  ────────────────────────────────────────────────────────────────────" -ForegroundColor DarkGray
    }
}

function Pause-Menu {
    Write-Host "`n  ────────────────────────────────────────────────────────────────────" -ForegroundColor DarkGray
    Write-Host "  Premi un tasto per tornare al menu principale..." -ForegroundColor DarkCyan -NoNewline
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

# Menu Principale
function Show-Menu {
    Write-Banner ""
    Write-Host ""
    Write-Host "  ┌─ MANUTENZIONE E RIPARAZIONE SISTEMA ─────────────────────────────┐" -ForegroundColor DarkCyan
    Write-Host "  │  [1]  Ripara file di sistema (SFC /scannow)                      │" -ForegroundColor White
    Write-Host "  │  [2]  Ripara immagine di Windows (DISM RestoreHealth)            │" -ForegroundColor White
    Write-Host "  │  [3]  Controlla errori disco al riavvio (CHKDSK)                 │" -ForegroundColor White
    Write-Host "  │  [4]  Ottimizza dischi (Trim SSD / Deframmentazione HDD)         │" -ForegroundColor White
    Write-Host "  └──────────────────────────────────────────────────────────────────┘" -ForegroundColor DarkCyan
    Write-Host ""
    Write-Host "  ┌─ PULIZIA E PRESTAZIONI ──────────────────────────────────────────┐" -ForegroundColor DarkCyan
    Write-Host "  │  [5]  Pulizia profonda (File Temp, Prefetch e Cestino)           │" -ForegroundColor White
    Write-Host "  │  [6]  Pulizia cache Windows Update                               │" -ForegroundColor White
    Write-Host "  │  [7]  Aggiorna tutti i programmi installati (Winget)             │" -ForegroundColor White
    Write-Host "  │  [8]  Resetta cache Microsoft Store (WSReset)                    │" -ForegroundColor White
    Write-Host "  └──────────────────────────────────────────────────────────────────┘" -ForegroundColor DarkCyan
    Write-Host ""
    Write-Host "  ┌─ RETE, DIAGNOSTICA E AUTOMAZIONE ────────────────────────────────┐" -ForegroundColor DarkCyan
    Write-Host "  │  [9]  Resetta connessione di rete e DNS                          │" -ForegroundColor White
    Write-Host "  │  [10] Report energia e stato salute batteria                     │" -ForegroundColor White
    Write-Host "  │  [11] Scheda tecnica completa del PC                             │" -ForegroundColor White
    Write-Host "  │  [12] ★ ESEGUI TUTTA LA MANUTENZIONE AUTOMATICA ★                │" -ForegroundColor Green
    Write-Host "  └──────────────────────────────────────────────────────────────────┘" -ForegroundColor DarkCyan
    Write-Host ""
    Write-Host "   [0] Esci dal programma" -ForegroundColor Red
    Write-Host ""
}

# ══════════════════════════════════════════════════════════════════════════
# FUNZIONI OPERATIVE
# ══════════════════════════════════════════════════════════════════════════

function Start-SFC {
    Write-Banner "RIPARAZIONE FILE DI SISTEMA (SFC)"
    sfc /scannow
    Write-Host "`n  [✓] Scansione SFC completata!" -ForegroundColor Green
    Pause-Menu
}

function Start-DISM {
    Write-Banner "RIPARAZIONE IMMAGINE WINDOWS (DISM)"
    DISM /Online /Cleanup-Image /RestoreHealth
    Write-Host "`n  [✓] Ripristino DISM completato!" -ForegroundColor Green
    Pause-Menu
}

function Start-CHKDSK {
    Write-Banner "CONTROLLO INTEGRITÀ DISCO (CHKDSK)"
    Write-Host "  Questa operazione richiede il riavvio del computer." -ForegroundColor Gray
    $choice = Read-Host "`n  Vuoi programmare il controllo al prossimo riavvio? (S/N)"
    if ($choice -match '^[Ss]$') {
        chkdsk C: /f /r
        Write-Host "`n  [✓] CHKDSK programmato. Riavvia il PC per avviarlo." -ForegroundColor Green
    } else {
        Write-Host "`n  [!] Operazione annullata." -ForegroundColor Yellow
    }
    Pause-Menu
}

function Start-OptimizeDrives {
    Write-Banner "OTTIMIZZAZIONE UNITÀ DI ARCHIVIAZIONE"
    Write-Host "  Ottimizzazione unità C: in corso (TRIM/Defrag)..." -ForegroundColor Gray
    Optimize-Volume -DriveLetter C -Verbose
    Write-Host "`n  [✓] Unità ottimizzata con successo!" -ForegroundColor Green
    Pause-Menu
}

function Start-Cleanup {
    Write-Banner "PULIZIA PROFONDA FILE TEMPORANEI E CESTINO"
    Write-Host "  • Eliminazione file temporanei utente..." -ForegroundColor Gray
    Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "  • Eliminazione file temporanei di sistema..." -ForegroundColor Gray
    Remove-Item -Path "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "  • Pulizia file Prefetch obsoleti..." -ForegroundColor Gray
    Remove-Item -Path "C:\Windows\Prefetch\*" -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "  • Svuotamento Cestino..." -ForegroundColor Gray
    Clear-RecycleBin -Force -ErrorAction SilentlyContinue
    Write-Host "`n  [✓] Pulizia completata! Spazio liberato." -ForegroundColor Green
    Pause-Menu
}

function Start-WindowsUpdateCleanup {
    Write-Banner "PULIZIA CACHE WINDOWS UPDATE"
    Write-Host "  Arresto servizio Windows Update..." -ForegroundColor Gray
    Stop-Service -Name wuauserv -Force -ErrorAction SilentlyContinue
    Stop-Service -Name bits -Force -ErrorAction SilentlyContinue
    Write-Host "  Eliminazione file di installazione scaricati..." -ForegroundColor Gray
    Remove-Item -Path "C:\Windows\SoftwareDistribution\Download\*" -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "  Riavvio servizi..." -ForegroundColor Gray
    Start-Service -Name bits -ErrorAction SilentlyContinue
    Start-Service -Name wuauserv -ErrorAction SilentlyContinue
    Write-Host "`n  [✓] Cache Windows Update pulita!" -ForegroundColor Green
    Pause-Menu
}

function Start-WingetUpdate {
    Write-Banner "AGGIORNAMENTO PROGRAMMI (WINGET)"
    if (Get-Command winget -ErrorAction SilentlyContinue) {
        Write-Host "  Ricerca e installazione aggiornamenti in corso...`n" -ForegroundColor Gray
        winget upgrade --all --accept-source-agreements --accept-package-agreements
        Write-Host "`n  [✓] Aggiornamento programmi completato!" -ForegroundColor Green
    } else {
        Write-Host "  [!] Winget non è installato o non è disponibile su questo PC." -ForegroundColor Red
    }
    Pause-Menu
}

function Start-StoreReset {
    Write-Banner "RESET CACHE MICROSOFT STORE"
    Write-Host "  Pulizia della cache dello Store in corso..." -ForegroundColor Gray
    Start-Process "wsreset.exe" -Wait
    Write-Host "`n  [✓] Cache Microsoft Store resettata!" -ForegroundColor Green
    Pause-Menu
}

function Start-NetworkReset {
    Write-Banner "RESET CONFIGURAZIONE DI RETE E DNS"
    netsh winsock reset | Out-Null
    netsh int ip reset | Out-Null
    ipconfig /release | Out-Null
    ipconfig /renew | Out-Null
    ipconfig /flushdns | Out-Null
    Write-Host "  [✓] Winsock, IP e cache DNS resettati!" -ForegroundColor Green
    Write-Host "  [i] Consigliato riavviare il PC per completare." -ForegroundColor Yellow
    Pause-Menu
}

function Start-EnergyReport {
    Write-Banner "REPORT ENERGIA E SALUTE BATTERIA"
    $desktopPath = [Environment]::GetFolderPath("Desktop")
    $batteryPath = "$desktopPath\Report-Batteria.html"
    $energyPath = "$desktopPath\Report-Energia.html"
    
    Write-Host "  Generazione report batteria sul Desktop..." -ForegroundColor Gray
    powercfg /batteryreport /output "$batteryPath" | Out-Null
    Write-Host "  Generazione analisi risparmio energetico (attendere 60 sec)..." -ForegroundColor Gray
    powercfg /energy /output "$energyPath" | Out-Null
    
    Write-Host "`n  [✓] Report salvati direttamente sul tuo Desktop:" -ForegroundColor Green
    if (Test-Path $batteryPath) { Write-Host "      -> $batteryPath" -ForegroundColor Cyan }
if (Test-Path $energyPath)  { Write-Host "      -> $energyPath" -ForegroundColor Cyan }
Pause-Menu
}
function Start-SystemInfo {
Write-Banner "SCHEDA TECNICA DEL SISTEMA"
$cs = Get-CimInstance Win32_ComputerSystem
$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor
$gpu = Get-CimInstance Win32_VideoController
$bios = Get-CimInstance Win32_Bios
Write-Host ("  Produttore / Modello : {0} {1}" -f $cs.Manufacturer, $cs.Model) -ForegroundColor White
Write-Host ("  Sistema Operativo    : {0} (Build {1})" -f $os.Caption, $os.BuildNumber) -ForegroundColor White
Write-Host ("  Processore (CPU)     : {0}" -f $cpu.Name) -ForegroundColor White
Write-Host ("  Scheda Video (GPU)   : {0}" -f ($gpu.Name -join " / ")) -ForegroundColor White
Write-Host ("  Memoria RAM Totale   : {0} GB" -f [math]::Round($cs.TotalPhysicalMemory / 1GB, 2)) -ForegroundColor White
Write-Host ("  Seriale BIOS         : {0}" -f $bios.SerialNumber) -ForegroundColor White
Pause-Menu
}
function Start-FullMaintenance {
Write-Banner "MANUTENZIONE COMPLETA AUTOMATICA"
$steps = @(
@{ Name = "Pulizia file temporanei e Cestino"; Action = {
Remove-Item "$env:TEMP*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "C:\Windows\Temp*" -Recurse -Force -ErrorAction SilentlyContinue
Clear-RecycleBin -Force -ErrorAction SilentlyContinue
}},
@{ Name = "Pulizia cache Windows Update"; Action = {
Stop-Service wuauserv -Force -ErrorAction SilentlyContinue
Remove-Item "C:\Windows\SoftwareDistribution\Download*" -Recurse -Force -ErrorAction SilentlyContinue
Start-Service wuauserv -ErrorAction SilentlyContinue
}},
@{ Name = "Riparazione immagine Windows (DISM)"; Action = {
DISM /Online /Cleanup-Image /RestoreHealth | Out-Null
}},
@{ Name = "Riparazione file di sistema (SFC)"; Action = {
sfc /scannow | Out-Null
}},
@{ Name = "Ottimizzazione unità disco C:"; Action = {
Optimize-Volume -DriveLetter C -ErrorAction SilentlyContinue
}},
@{ Name = "Reset rete e pulizia cache DNS"; Action = {
netsh winsock reset | Out-Null
ipconfig /flushdns | Out-Null
}}
)
for ($i = 0; $i -lt $steps.Count; $i++) {
$percent = [math]::Round((($i) / $steps.Count) * 100)
Write-Progress -Activity "Manutenzione PC in corso..." -Status $steps[$i].Name -PercentComplete $percent
Write-Host ("  [{0}/{1}] {2}..." -f ($i + 1), $steps.Count, $steps[$i].Name) -ForegroundColor Cyan
& $steps[$i].Action
}
Write-Progress -Activity "Manutenzione PC in corso..." -Completed
Write-Host "`n  ╔══════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "  ║             ★ MANUTENZIONE COMPLETATA CON SUCCESSO! ★            ║" -ForegroundColor Green
Write-Host "  ║       Riavvia il PC per applicare tutte le ottimizzazioni.       ║" -ForegroundColor White
Write-Host "  ╚══════════════════════════════════════════════════════════════════╝" -ForegroundColor Green
Pause-Menu
}

Loop Principale

do {
Show-Menu
$choice = Read-Host "  ➤ Seleziona un'opzione (0-12)"
switch ($choice) {
'1'  { Start-SFC }
'2'  { Start-DISM }
'3'  { Start-CHKDSK }
'4'  { Start-OptimizeDrives }
'5'  { Start-Cleanup }
'6'  { Start-WindowsUpdateCleanup }
'7'  { Start-WingetUpdate }
'8'  { Start-StoreReset }
'9'  { Start-NetworkReset }
'10' { Start-EnergyReport }
'11' { Start-SystemInfo }
'12' { Start-FullMaintenance }
'0'  {
Clear-Host
Write-Host "n  Grazie per aver usato OTTIMIZZA PC PRO! Alla prossima.n" -ForegroundColor Cyan
Start-Sleep -Seconds 1
}
default {
Write-Host "`n  [!] Opzione non valida! Inserisci un numero da 0 a 12." -ForegroundColor Red
Start-Sleep -Seconds 1
}
}
} while ($choice -ne '0')

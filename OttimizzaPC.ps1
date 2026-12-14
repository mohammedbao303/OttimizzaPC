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

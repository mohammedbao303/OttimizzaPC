# ════════════════════════════════════════════════════════════════
# 🚀 OTTIMIZZA PC - PowerShell Tool
# Salva come: OttimizzaPC.ps1
# Esegui come: Tasto destro > "Esegui con PowerShell" (Admin)
# ════════════════════════════════════════════════════════════════

# Richiedi privilegi di amministratore
if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "  Questo script richiede privilegi di amministratore!" -ForegroundColor Red
    Write-Host "Chiudi e riapri PowerShell come Amministratore." -ForegroundColor Yellow
    Start-Sleep -Seconds 3
    exit
}

# Funzione per il menu
function Show-Menu {
    Clear-Host
    Write-Host "|-----------------------------------------------------------|" -ForegroundColor Cyan
    Write-Host "|      OTTIMIZZA PC - PowerShell Tool - Mohammed Bao        |" -ForegroundColor Cyan
    Write-Host "|-----------------------------------------------------------|" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  [1] Ripara file di sistema (SFC)" -ForegroundColor White
    Write-Host "  [2] Ripara immagine Windows (DISM)" -ForegroundColor White
    Write-Host "  [3] Controlla disco (CHKDSK)" -ForegroundColor White
    Write-Host "  [4] Pulisci file temporanei" -ForegroundColor White
    Write-Host "  [5] Resetta connessione di rete" -ForegroundColor White
    Write-Host "  [6] Report consumo energia" -ForegroundColor White
    Write-Host "  [7] Informazioni sistema" -ForegroundColor White
    Write-Host "  [8] Pulizia Windows Update" -ForegroundColor White
    Write-Host "  [9] Esegui TUTTA la manutenzione" -ForegroundColor Green
    Write-Host ""
    Write-Host "  [0] Esci" -ForegroundColor Red
    Write-Host ""
    Write-Host "|-----------------------------------------------------------|" -ForegroundColor Cyan
}

# Funzioni per le operazioni
function Start-SFC {
    Write-Host "`n[-] Esecuzione SFC /scannow..." -ForegroundColor Yellow
    sfc /scannow
    Write-Host "`n SFC completato!" -ForegroundColor Green
    Pause
}

function Start-DISM {
    Write-Host "`n[-] Esecuzione DISM RestoreHealth..." -ForegroundColor Yellow
    DISM /Online /Cleanup-Image /RestoreHealth
    Write-Host "`n DISM completato!" -ForegroundColor Green
    Pause
}

function Start-CHKDSK {
    Write-Host "`n[-] CHKDSK richiede il riavvio del sistema." -ForegroundColor Yellow
    $choice = Read-Host "Programmare al prossimo riavvio? (S/N)"
    if ($choice -eq 'S' -or $choice -eq 's') {
        chkdsk C: /f /r
        Write-Host "`n CHKDSK programmato. Riavvia il PC per iniziare." -ForegroundColor Green
    }
    Pause
}

function Start-Cleanup {
    Write-Host "`n[-] Pulizia file temporanei..." -ForegroundColor Yellow
    Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item -Path "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host " File temporanei eliminati!" -ForegroundColor Green
    Pause
}

function Start-NetworkReset {
    Write-Host "`n[-] Reset configurazione di rete..." -ForegroundColor Yellow
    netsh winsock reset
    netsh int ip reset
    ipconfig /flushdns
    Write-Host "`n Rete resettata! Riavvia il PC." -ForegroundColor Green
    Pause
}

function Start-EnergyReport {
    Write-Host "`n[-] Generazione report energia..." -ForegroundColor Yellow
    powercfg /energy
    Write-Host "`n Report: C:\Windows\system32\energy-report.html" -ForegroundColor Cyan
    Pause
}

function Start-SystemInfo {
    Write-Host "`n[-] Informazioni sistema:" -ForegroundColor Yellow
    Get-ComputerInfo | Select-Object CsName, OsName, OsVersion, CsProcessors | Format-List
    Get-CimInstance -ClassName Win32_Bios | Select-Object SerialNumber | Format-List
    Get-CimInstance -ClassName Win32_ComputerSystem | Select-Object Model | Format-List
    Get-CimInstance -ClassName Win32_Processor | Select-Object Name | Format-List
    Pause
}

function Start-WindowsUpdateCleanup {
    Write-Host "`n[-] Pulizia cache Windows Update..." -ForegroundColor Yellow
    Stop-Service -Name wuauserv -Force -ErrorAction SilentlyContinue
    Remove-Item -Path "C:\Windows\SoftwareDistribution\Download\*" -Recurse -Force -ErrorAction SilentlyContinue
    Start-Service -Name wuauserv -ErrorAction SilentlyContinue
    Write-Host " Cache Windows Update pulita!" -ForegroundColor Green
    Pause
}

function Start-FullMaintenance {
    Write-Host "`n[-] Avvio manutenzione completa..." -ForegroundColor Yellow
    Write-Host "[1/5] SFC..." -ForegroundColor Gray; sfc /scannow | Out-Null
    Write-Host "[2/5] DISM..." -ForegroundColor Gray; DISM /Online /Cleanup-Image /RestoreHealth | Out-Null
    Write-Host "[3/5] Pulizia TEMP..." -ForegroundColor Gray; Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "[4/5] Reset rete..." -ForegroundColor Gray; netsh winsock reset | Out-Null; ipconfig /flushdns | Out-Null
    Write-Host "[5/5] Pulizia Update..." -ForegroundColor Gray; Stop-Service wuauserv -Force -ErrorAction SilentlyContinue; Remove-Item -Path "C:\Windows\SoftwareDistribution\Download\*" -Recurse -Force -ErrorAction SilentlyContinue; Start-Service wuauserv -ErrorAction SilentlyContinue
    Write-Host "|-----------------------------------------------------------|" -ForegroundColor Green
    Write-Host "|    MANUTENZIONE COMPLETATA!                 |" -ForegroundColor Green
    Write-Host "|     Riavvia il PC per applicare le modifiche       | " -ForegroundColor Green
    Write-Host "|-----------------------------------------------------------|" -ForegroundColor Green
    Pause
}

# Loop principale
do {
    Show-Menu
    $choice = Read-Host "Seleziona un'opzione (0-9)"
    
    switch ($choice) {
        '1' { Start-SFC }
        '2' { Start-DISM }
        '3' { Start-CHKDSK }
        '4' { Start-Cleanup }
        '5' { Start-NetworkReset }
        '6' { Start-EnergyReport }
        '7' { Start-SystemInfo }
        '8' { Start-WindowsUpdateCleanup }
        '9' { Start-FullMaintenance }
        '0' { Write-Host " Grazie per aver usato OttimizzaPC!" -ForegroundColor Cyan; Start-Sleep -Seconds 2 }
        default { Write-Host "  Opzione non valida!" -ForegroundColor Red; Start-Sleep -Seconds 1 }
    }
} while ($choice -ne '0')
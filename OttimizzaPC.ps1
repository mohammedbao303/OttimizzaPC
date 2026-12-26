# ══════════════════════════════════════════════════════════════════════════
# 🚀 OTTIMIZZA PC PRO / PC OPTIMIZER PRO - PowerShell Tool
# Esegui con: irm https://raw.githubusercontent.com/mohammedbao303/OttimizzaPC/refs/heads/main/OttimizzaPC.ps1 | iex
# ══════════════════════════════════════════════════════════════════════════

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$Host.UI.RawUI.WindowTitle = "OTTIMIZZA PC PRO - by Mohammed Bao"

# 1. Controllo privilegi di Amministratore (Compatibile anche con iex)
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "`n  [!] Questo script richiede i privilegi di Amministratore!" -ForegroundColor Red
    Write-Host "  [!] This script requires Administrator privileges!" -ForegroundColor Red
    Write-Host "  [!] Ce script nécessite des privilèges d'administrateur !" -ForegroundColor Red
    Write-Host "  [!] ¡Este script requiere privilegios de Administrador!`n" -ForegroundColor Red
    Pause
    exit
}

# 2. Dizionario Multilingua (IT, EN, FR, ES)
$Translations = @{
    IT = @{
        AppTitle          = "🚀 OTTIMIZZA PC - SYSTEM TOOL"
        StatusFree        = "liberi"
        PauseMsg          = "Premi un tasto per tornare al menu principale..."
        Cat1              = "MANUTENZIONE E RIPARAZIONE SISTEMA"
        Opt1              = "Ripara file di sistema (SFC /scannow)"
        Opt2              = "Ripara immagine di Windows (DISM RestoreHealth)"
        Opt3              = "Controlla errori disco al riavvio (CHKDSK)"
        Opt4              = "Ottimizza dischi (Trim SSD / Deframmentazione HDD)"
        Cat2              = "PULIZIA E PRESTAZIONI"
        Opt5              = "Pulizia profonda (File Temp, Prefetch e Cestino)"
        Opt6              = "Pulizia cache Windows Update"
        Opt7              = "Aggiorna tutti i programmi installati (Winget)"
        Opt8              = "Resetta cache Microsoft Store (WSReset)"
        Cat3              = "RETE, DIAGNOSTICA E AUTOMAZIONE"
        Opt9              = "Resetta connessione di rete e DNS"
        Opt10             = "Report energia e stato salute batteria"
        Opt11             = "Scheda tecnica completa del PC"
        Opt12             = "★ ESEGUI TUTTA LA MANUTENZIONE AUTOMATICA ★"
        OptLang           = "Cambia lingua / Change language"
        Opt0              = "Esci dal programma"
        SelectOpt         = "➤ Seleziona un'opzione (0-13)"
        InvalidOpt        = "[!] Opzione non valida! Inserisci un numero da 0 a 13."
        ExitMsg           = "Grazie per aver usato OTTIMIZZA PC PRO! Alla prossima."

        SfcTitle          = "RIPARAZIONE FILE DI SISTEMA (SFC)"
        SfcDone           = "[✓] Scansione SFC completata!"
        DismTitle         = "RIPARAZIONE IMMAGINE WINDOWS (DISM)"
        DismDone          = "[✓] Ripristino DISM completato!"
        ChkdskTitle       = "CONTROLLO INTEGRITÀ DISCO (CHKDSK)"
        ChkdskWarn        = "Questa operazione richiede il riavvio del computer."
        ChkdskPrompt      = "Vuoi programmare il controllo al prossimo riavvio? (S/N)"
        ChkdskYesRegex    = "^[SsYy]$"
        ChkdskDone        = "[✓] CHKDSK programmato. Riavvia il PC per avviarlo."
        ChkdskCancel      = "[!] Operazione annullata."
        OptDriveTitle     = "OTTIMIZZAZIONE UNITÀ DI ARCHIVIAZIONE"
        OptDriveRun       = "Ottimizzazione unità C: in corso (TRIM/Defrag)..."
        OptDriveDone      = "[✓] Unità ottimizzata con successo!"
        CleanTitle        = "PULIZIA PROFONDA FILE TEMPORANEI E CESTINO"
        CleanStep1        = "• Eliminazione file temporanei utente..."
        CleanStep2        = "• Eliminazione file temporanei di sistema..."
        CleanStep3        = "• Pulizia file Prefetch obsoleti..."
        CleanStep4        = "• Svuotamento Cestino..."
        CleanDone         = "[✓] Pulizia completata! Spazio liberato."
        WuTitle           = "PULIZIA CACHE WINDOWS UPDATE"
        WuStep1           = "Arresto servizio Windows Update..."
        WuStep2           = "Eliminazione file di installazione scaricati..."
        WuStep3           = "Riavvio servizi..."
        WuDone            = "[✓] Cache Windows Update pulita!"
        WingetTitle       = "AGGIORNAMENTO PROGRAMMI (WINGET)"
        WingetRun         = "Ricerca e installazione aggiornamenti in corso..."
        WingetDone        = "[✓] Aggiornamento programmi completato!"
        WingetErr         = "[!] Winget non è installato o non è disponibile su questo PC."
        StoreTitle        = "RESET CACHE MICROSOFT STORE"
        StoreRun          = "Pulizia della cache dello Store in corso..."
        StoreDone         = "[✓] Cache Microsoft Store resettata!"
        NetTitle          = "RESET CONFIGURAZIONE DI RETE E DNS"
        NetDone           = "[✓] Winsock, IP e cache DNS resettati!"
        NetWarn           = "[i] Consigliato riavviare il PC per completare."
        EnergyTitle       = "REPORT ENERGIA E SALUTE BATTERIA"
        EnergyStep1       = "Generazione report batteria sul Desktop..."
        EnergyStep2       = "Generazione analisi risparmio energetico (attendere 60 sec)..."
        EnergyDone        = "[✓] Report salvati direttamente sul tuo Desktop:"
        SysTitle          = "SCHEDA TECNICA DEL SISTEMA"
        SysManuf          = "Produttore / Modello"
        SysOS             = "Sistema Operativo"
        SysCPU            = "Processore (CPU)"
        SysGPU            = "Scheda Video (GPU)"
        SysRAM            = "Memoria RAM Totale"
        SysBIOS           = "Seriale BIOS"
        FullTitle         = "MANUTENZIONE COMPLETA AUTOMATICA"
        FullStep1         = "Pulizia file temporanei e Cestino"
        FullStep2         = "Pulizia cache Windows Update"
        FullStep3         = "Riparazione immagine Windows (DISM)"
        FullStep4         = "Riparazione file di sistema (SFC)"
        FullStep5         = "Ottimizzazione unità disco C:"
        FullStep6         = "Reset rete e pulizia cache DNS"
        FullProg          = "Manutenzione PC in corso..."
        FullBox1          = "★ MANUTENZIONE COMPLETATA CON SUCCESSO! ★"
        FullBox2          = "Riavvia il PC per applicare tutte le ottimizzazioni."
    }
    EN = @{
        AppTitle          = "🚀 PC OPTIMIZER - SYSTEM TOOL"
        StatusFree        = "free"
        PauseMsg          = "Press any key to return to the main menu..."
        Cat1              = "SYSTEM MAINTENANCE & REPAIR"
        Opt1              = "Repair system files (SFC /scannow)"
        Opt2              = "Repair Windows image (DISM RestoreHealth)"
        Opt3              = "Check disk errors on reboot (CHKDSK)"
        Opt4              = "Optimize drives (SSD Trim / HDD Defrag)"
        Cat2              = "CLEANUP & PERFORMANCE"
        Opt5              = "Deep cleanup (Temp files, Prefetch & Recycle Bin)"
        Opt6              = "Clean Windows Update cache"
        Opt7              = "Update all installed programs (Winget)"
        Opt8              = "Reset Microsoft Store cache (WSReset)"
        Cat3              = "NETWORK, DIAGNOSTICS & AUTOMATION"
        Opt9              = "Reset network connection and DNS"
        Opt10             = "Energy report and battery health status"
        Opt11             = "Full PC hardware specifications"
        Opt12             = "★ RUN FULL AUTOMATIC MAINTENANCE ★"
        OptLang           = "Change language / Cambia lingua"
        Opt0              = "Exit program"
        SelectOpt         = "➤ Select an option (0-13)"
        InvalidOpt        = "[!] Invalid option! Enter a number from 0 to 13."
        ExitMsg           = "Thank you for using PC OPTIMIZER PRO! See you next time."

        SfcTitle          = "SYSTEM FILE REPAIR (SFC)"
        SfcDone           = "[✓] SFC scan completed!"
        DismTitle         = "WINDOWS IMAGE REPAIR (DISM)"
        DismDone          = "[✓] DISM restore completed!"
        ChkdskTitle       = "DISK INTEGRITY CHECK (CHKDSK)"
        ChkdskWarn        = "This operation requires a computer restart."
        ChkdskPrompt      = "Do you want to schedule the check on next reboot? (Y/N)"
        ChkdskYesRegex    = "^[Yy]$"
        ChkdskDone        = "[✓] CHKDSK scheduled. Reboot your PC to start it."
        ChkdskCancel      = "[!] Operation canceled."
        OptDriveTitle     = "STORAGE DRIVE OPTIMIZATION"
        OptDriveRun       = "Optimizing drive C: in progress (TRIM/Defrag)..."
        OptDriveDone      = "[✓] Drive optimized successfully!"
        CleanTitle        = "DEEP CLEANUP OF TEMP FILES & RECYCLE BIN"
        CleanStep1        = "• Deleting user temporary files..."
        CleanStep2        = "• Deleting system temporary files..."
        CleanStep3        = "• Cleaning obsolete Prefetch files..."
        CleanStep4        = "• Emptying Recycle Bin..."
        CleanDone         = "[✓] Cleanup completed! Space freed."
        WuTitle           = "WINDOWS UPDATE CACHE CLEANUP"
        WuStep1           = "Stopping Windows Update service..."
        WuStep2           = "Deleting downloaded installation files..."
        WuStep3           = "Restarting services..."
        WuDone            = "[✓] Windows Update cache cleaned!"
        WingetTitle       = "PROGRAM UPDATES (WINGET)"
        WingetRun         = "Searching and installing updates..."
        WingetDone        = "[✓] Program updates completed!"
        WingetErr         = "[!] Winget is not installed or unavailable on this PC."
        StoreTitle        = "MICROSOFT STORE CACHE RESET"
        StoreRun          = "Cleaning Store cache..."
        StoreDone         = "[✓] Microsoft Store cache reset!"
        NetTitle          = "NETWORK & DNS CONFIGURATION RESET"
        NetDone           = "[✓] Winsock, IP, and DNS cache reset!"
        NetWarn           = "[i] Restarting your PC is recommended to complete."
EnergyTitle       = "ENERGY & BATTERY HEALTH REPORT"
EnergyStep1       = "Generating battery report on Desktop..."
EnergyStep2       = "Generating energy efficiency analysis (wait 60 sec)..."
EnergyDone        = "[✓] Reports saved directly to your Desktop:"
SysTitle          = "SYSTEM SPECIFICATIONS"
SysManuf          = "Manufacturer / Model"
SysOS             = "Operating System"
SysCPU            = "Processor (CPU)"
SysGPU            = "Graphics Card (GPU)"
SysRAM            = "Total RAM Memory"
SysBIOS           = "BIOS Serial"
FullTitle         = "FULL AUTOMATIC MAINTENANCE"
FullStep1         = "Cleaning temporary files and Recycle Bin"
FullStep2         = "Cleaning Windows Update cache"
FullStep3         = "Repairing Windows image (DISM)"
FullStep4         = "Repairing system files (SFC)"
FullStep5         = "Optimizing disk drive C:"
FullStep6         = "Resetting network and flushing DNS cache"
FullProg          = "PC Maintenance in progress..."
FullBox1          = "★ MAINTENANCE COMPLETED SUCCESSFULLY! ★"
FullBox2          = "Restart your PC to apply all optimizations."
}
FR = @{
AppTitle          = "🚀 OPTIMISEUR PC - OUTIL SYSTÈME"
StatusFree        = "libres"
PauseMsg          = "Appuyez sur une touche pour revenir au menu principal..."
Cat1              = "MAINTENANCE ET RÉPARATION DU SYSTÈME"
Opt1              = "Réparer les fichiers système (SFC /scannow)"
Opt2              = "Réparer l'image Windows (DISM RestoreHealth)"
Opt3              = "Vérifier les erreurs disque au redémarrage (CHKDSK)"
Opt4              = "Optimiser les disques (Trim SSD / Défragmentation HDD)"
Cat2              = "NETTOYAGE ET PERFORMANCES"
Opt5              = "Nettoyage profond (Fichiers Temp, Prefetch et Corbeille)"
Opt6              = "Nettoyer le cache de Windows Update"
Opt7              = "Mettre à jour tous les programmes (Winget)"
Opt8              = "Réinitialiser le cache Microsoft Store (WSReset)"
Cat3              = "RÉSEAU, DIAGNOSTIC ET AUTOMATISATION"
Opt9              = "Réinitialiser la connexion réseau et le DNS"
Opt10             = "Rapport d'énergie et état de santé de la batterie"
Opt11             = "Fiche technique complète du PC"
Opt12             = "★ EXÉCUTER TOUTE LA MAINTENANCE AUTOMATIQUE ★"
OptLang           = "Changer de langue / Change language"
Opt0              = "Quitter le programme"
SelectOpt         = "➤ Sélectionnez une option (0-13)"
InvalidOpt        = "[!] Option invalide ! Entrez un numéro de 0 à 13."
ExitMsg           = "Merci d'avoir utilisé OPTIMISEUR PC PRO ! À bientôt."
SfcTitle          = "RÉPARATION DES FICHIERS SYSTÈME (SFC)"
SfcDone           = "[✓] Analyse SFC terminée !"
DismTitle         = "RÉPARATION DE L'IMAGE WINDOWS (DISM)"
DismDone          = "[✓] Restauration DISM terminée !"
ChkdskTitle       = "VÉRIFICATION DE L'INTÉGRITÉ DU DISQUE (CHKDSK)"
ChkdskWarn        = "Cette opération nécessite le redémarrage de l'ordinateur."
ChkdskPrompt      = "Voulez-vous planifier la vérification au prochain démarrage ? (O/N)"
ChkdskYesRegex    = "^[OoYy]$"
ChkdskDone        = "[✓] CHKDSK planifié. Redémarrez le PC pour le lancer."
ChkdskCancel      = "[!] Opération annulée."
OptDriveTitle     = "OPTIMISATION DES UNITÉS DE STOCKAGE"
OptDriveRun       = "Optimisation du lecteur C: en cours (TRIM/Défrag)..."
OptDriveDone      = "[✓] Lecteur optimisé avec succès !"
CleanTitle        = "NETTOYAGE PROFOND FICHIERS TEMPORAIRES ET CORBEILLE"
CleanStep1        = "• Suppression des fichiers temporaires utilisateur..."
CleanStep2        = "• Suppression des fichiers temporaires système..."
CleanStep3        = "• Nettoyage des fichiers Prefetch obsolètes..."
CleanStep4        = "• Vidage de la Corbeille..."
CleanDone         = "[✓] Nettoyage terminé ! Espace libéré."
WuTitle           = "NETTOYAGE DU CACHE WINDOWS UPDATE"
WuStep1           = "Arrêt du service Windows Update..."
WuStep2           = "Suppression des fichiers d'installation téléchargés..."
WuStep3           = "Redémarrage des services..."
WuDone            = "[✓] Cache Windows Update nettoyé !"
WingetTitle       = "MISE À JOUR DES PROGRAMMES (WINGET)"
WingetRun         = "Recherche et installation des mises à jour en cours..."
WingetDone        = "[✓] Mise à jour des programmes terminée !"
WingetErr         = "[!] Winget n'est pas installé ou indisponible sur ce PC."
StoreTitle        = "RÉINITIALISATION DU CACHE MICROSOFT STORE"
StoreRun          = "Nettoyage du cache du Store en cours..."
StoreDone         = "[✓] Cache Microsoft Store réinitialisé !"
NetTitle          = "RÉINITIALISATION RÉSEAU ET DNS"
NetDone           = "[✓] Winsock, IP et cache DNS réinitialisés !"
NetWarn           = "[i] Il est conseillé de redémarrer le PC pour terminer."
EnergyTitle       = "RAPPORT D'ÉNERGIE ET SANTÉ DE LA BATTERIE"
EnergyStep1       = "Génération du rapport batterie sur le Bureau..."
EnergyStep2       = "Génération de l'analyse énergétique (patientez 60 sec)..."
EnergyDone        = "[✓] Rapports enregistrés directement sur votre Bureau :"
SysTitle          = "FICHE TECHNIQUE DU SYSTÈME"
SysManuf          = "Fabricant / Modèle"
SysOS             = "Système d'exploitation"
SysCPU            = "Processeur (CPU)"
SysGPU            = "Carte Graphique (GPU)"
SysRAM            = "Mémoire RAM Totale"
SysBIOS           = "Numéro de série BIOS"
FullTitle         = "MAINTENANCE COMPLÈTE AUTOMATIQUE"
FullStep1         = "Nettoyage fichiers temporaires et Corbeille"
FullStep2         = "Nettoyage du cache Windows Update"
FullStep3         = "Réparation de l'image Windows (DISM)"
FullStep4         = "Réparation des fichiers système (SFC)"
FullStep5         = "Optimisation du disque dur C:"
FullStep6         = "Réinitialisation réseau et vidage cache DNS"
FullProg          = "Maintenance du PC en cours..."
FullBox1          = "★ MAINTENANCE TERMINÉE AVEC SUCCÈS ! ★"
FullBox2          = "Redémarrez le PC pour appliquer toutes les optimisations."
}
ES = @{
AppTitle          = "🚀 OPTIMIZADOR PC - HERRAMIENTA DEL SISTEMA"
StatusFree        = "libres"
PauseMsg          = "Presiona una tecla para volver al menú principal..."
Cat1              = "MANTENIMIENTO Y REPARACIÓN DEL SISTEMA"
Opt1              = "Reparar archivos del sistema (SFC /scannow)"
Opt2              = "Reparar imagen de Windows (DISM RestoreHealth)"
Opt3              = "Comprobar errores de disco al reiniciar (CHKDSK)"
Opt4              = "Optimizar discos (Trim SSD / Desfragmentación HDD)"
Cat2              = "LIMPIEZA Y RENDIMIENTO"
Opt5              = "Limpieza profunda (Archivos Temp, Prefetch y Papelera)"
Opt6              = "Limpiar caché de Windows Update"
Opt7              = "Actualizar todos los programas instalados (Winget)"
Opt8              = "Restablecer caché de Microsoft Store (WSReset)"
Cat3              = "RED, DIAGNÓSTICO Y AUTOMATIZACIÓN"
Opt9              = "Restablecer conexión de red y DNS"
Opt10             = "Informe de energía y estado de salud de la batería"
Opt11             = "Ficha técnica completa del PC"
Opt12             = "★ EJECUTAR TODO EL MANTENIMIENTO AUTOMÁTICO ★"
OptLang           = "Cambiar idioma / Change language"
Opt0              = "Salir del programa"
SelectOpt         = "➤ Selecciona una opción (0-13)"
InvalidOpt        = "[!] ¡Opción no válida! Introduce un número del 0 al 13."
ExitMsg           = "¡Gracias por usar OPTIMIZADOR PC PRO! Hasta la próxima."
SfcTitle          = "REPARACIÓN DE ARCHIVOS DEL SISTEMA (SFC)"
SfcDone           = "[✓] ¡Análisis SFC completado!"
DismTitle         = "REPARACIÓN DE IMAGEN DE WINDOWS (DISM)"
DismDone          = "[✓] ¡Restauración DISM completada!"
ChkdskTitle       = "COMPROBACIÓN DE INTEGRIDAD DEL DISCO (CHKDSK)"
ChkdskWarn        = "Esta operación requiere reiniciar el equipo."
ChkdskPrompt      = "¿Deseas programar la comprobación en el próximo reinicio? (S/N)"
ChkdskYesRegex    = "^[SsYy]$"
ChkdskDone        = "[✓] CHKDSK programado. Reinicia el PC para iniciarlo."
ChkdskCancel      = "[!] Operación cancelada."
OptDriveTitle     = "OPTIMIZACIÓN DE UNIDADES DE ALMACENAMIENTO"
OptDriveRun       = "Optimizando unidad C: en curso (TRIM/Desfrag)..."
OptDriveDone      = "[✓] ¡Unidad optimizada con éxito!"
CleanTitle        = "LIMPIEZA PROFUNDA DE TEMPORALES Y PAPELERA"
CleanStep1        = "• Eliminando archivos temporales de usuario..."
CleanStep2        = "• Eliminando archivos temporales del sistema..."
CleanStep3        = "• Limpiando archivos Prefetch obsoletos..."
CleanStep4        = "• Vaciando la Papelera de reciclaje..."
CleanDone         = "[✓] ¡Limpieza completada! Espacio liberado."
WuTitle           = "LIMPIEZA DE CACHÉ DE WINDOWS UPDATE"
WuStep1           = "Deteniendo el servicio Windows Update..."
WuStep2           = "Eliminando archivos de instalación descargados..."
WuStep3           = "Reiniciando servicios..."
WuDone            = "[✓] ¡Caché de Windows Update limpia!"
WingetTitle       = "ACTUALIZACIÓN DE PROGRAMAS (WINGET)"
WingetRun         = "Buscando e instalando actualizaciones..."
WingetDone        = "[✓] ¡Actualización de programas completada!"
WingetErr         = "[!] Winget no está instalado o no está disponible en este PC."
StoreTitle        = "RESTABLECER CACHÉ DE MICROSOFT STORE"
StoreRun          = "Limpiando la caché de la Tienda..."
StoreDone         = "[✓] ¡Caché de Microsoft Store restablecida!"
NetTitle          = "RESTABLECER CONFIGURACIÓN DE RED Y DNS"
NetDone           = "[✓] ¡Winsock, IP y caché DNS restablecidos!"
NetWarn           = "[i] Se recomienda reiniciar el PC para completar."
EnergyTitle       = "INFORME DE ENERGÍA Y SALUD DE BATERÍA"
EnergyStep1       = "Generando informe de batería en el Escritorio..."
EnergyStep2       = "Generando análisis de ahorro de energía (espera 60 seg)..."
EnergyDone        = "[✓] Informes guardados directamente en tu Escritorio:"
SysTitle          = "FICHA TÉCNICA DEL SISTEMA"
SysManuf          = "Fabricante / Modelo"
SysOS             = "Sistema Operativo"
SysCPU            = "Procesador (CPU)"
SysGPU            = "Tarjeta Gráfica (GPU)"
SysRAM            = "Memoria RAM Total"
SysBIOS           = "Serial BIOS"
FullTitle         = "MANTENIMIENTO COMPLETO AUTOMÁTICO"
FullStep1         = "Limpieza de archivos temporales y Papelera"
FullStep2         = "Limpieza de caché de Windows Update"
FullStep3         = "Reparación de imagen de Windows (DISM)"
FullStep4         = "Reparación de archivos del sistema (SFC)"
FullStep5         = "Optimización de unidad de disco C:"
FullStep6         = "Restablecimiento de red y limpieza de caché DNS"
FullProg          = "Mantenimiento del PC en curso..."
FullBox1          = "★ ¡MANTENIMIENTO COMPLETADO CON ÉXITO! ★"
FullBox2          = "Reinicia el PC para aplicar todas las optimizaciones."
}
}

# 3. Selettore Lingua Iniziale

function Select-Language {
while ($true) {
Clear-Host
Write-Host "╔══════════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║            🌍 SELECT LANGUAGE / SELEZIONA LINGUA                     ║" -ForegroundColor White
Write-Host "║            CHOISIR LA LANGUE  / SELECCIONAR IDIOMA                   ║" -ForegroundColor DarkCyan
Write-Host "╚══════════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""
Write-Host "   [1] 🇮🇹 Italiano" -ForegroundColor White
Write-Host "   [2] 🇬🇧 English" -ForegroundColor White
Write-Host "   [3] 🇫🇷 Français" -ForegroundColor White
Write-Host "   [4] 🇪🇸 Español" -ForegroundColor White
Write-Host ""
$langChoice = Read-Host "  ➤ (1-4)"
switch ($langChoice) {
'1' { $script:T = $Translations['IT']; return }
'2' { $script:T = $Translations['EN']; return }
'3' { $script:T = $Translations['FR']; return }
'4' { $script:T = $Translations['ES']; return }
default {
Write-Host "`n  [!] Invalid choice / Scelta non valida (1-4)" -ForegroundColor Red
Start-Sleep -Seconds 1
}
}
}
}

# Funzioni di supporto per la grafica

function Write-Banner {
param([string]$Title)
Clear-Host
Write-Host "╔══════════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host ("║ {0,-68} ║" -f ("                  " + $T.AppTitle)) -ForegroundColor White
Write-Host "║                          by Mohammed Bao                             ║" -ForegroundColor DarkCyan
Write-Host "╠══════════════════════════════════════════════════════════════════════╣" -ForegroundColor Cyan
$os = Get-CimInstance Win32_OperatingSystem
$ramUsed = [math]::Round(($os.TotalVisibleMemorySize - $os.FreePhysicalMemory) / 1MB, 1)
$ramTotal = [math]::Round($os.TotalVisibleMemorySize / 1MB, 1)
$disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
$diskFree = [math]::Round($disk.FreeSpace / 1GB, 1)
$statusLine = "PC: $env:COMPUTERNAME | RAM: $ramUsed/$ramTotal GB | C: $diskFree GB $($T.StatusFree)"
Write-Host ("║ {0,-68} ║" -f $statusLine) -ForegroundColor Gray
Write-Host "╚══════════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
if ($Title) {
Write-Host "`n  ▶ $Title" -ForegroundColor Yellow
Write-Host "  ────────────────────────────────────────────────────────────────────" -ForegroundColor DarkGray
}
}
function Pause-Menu {
Write-Host "`n  ────────────────────────────────────────────────────────────────────" -ForegroundColor DarkGray
Write-Host "  $($T.PauseMsg)" -ForegroundColor DarkCyan -NoNewline
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

# Menu Principale

function Show-Menu {
Write-Banner ""
Write-Host ""
Write-Host ("  ┌─ {0,-64}┐" -f ($T.Cat1 + " ").PadRight(64, '─')) -ForegroundColor DarkCyan
Write-Host ("  │  [1]  {0,-59}│" -f $T.Opt1) -ForegroundColor White
Write-Host ("  │  [2]  {0,-59}│" -f $T.Opt2) -ForegroundColor White
Write-Host ("  │  [3]  {0,-59}│" -f $T.Opt3) -ForegroundColor White
Write-Host ("  │  [4]  {0,-59}│" -f $T.Opt4) -ForegroundColor White
Write-Host "  └──────────────────────────────────────────────────────────────────┘" -ForegroundColor DarkCyan
Write-Host ""
Write-Host ("  ┌─ {0,-64}┐" -f ($T.Cat2 + " ").PadRight(64, '─')) -ForegroundColor DarkCyan
Write-Host ("  │  [5]  {0,-59}│" -f $T.Opt5) -ForegroundColor White
Write-Host ("  │  [6]  {0,-59}│" -f $T.Opt6) -ForegroundColor White
Write-Host ("  │  [7]  {0,-59}│" -f $T.Opt7) -ForegroundColor White
Write-Host ("  │  [8]  {0,-59}│" -f $T.Opt8) -ForegroundColor White
Write-Host "  └──────────────────────────────────────────────────────────────────┘" -ForegroundColor DarkCyan
Write-Host ""
Write-Host ("  ┌─ {0,-64}┐" -f ($T.Cat3 + " ").PadRight(64, '─')) -ForegroundColor DarkCyan
Write-Host ("  │  [9]  {0,-59}│" -f $T.Opt9) -ForegroundColor White
Write-Host ("  │  [10] {0,-59}│" -f $T.Opt10) -ForegroundColor White
Write-Host ("  │  [11] {0,-59}│" -f $T.Opt11) -ForegroundColor White
Write-Host ("  │  [12] {0,-59}│" -f $T.Opt12) -ForegroundColor Green
Write-Host "  └──────────────────────────────────────────────────────────────────┘" -ForegroundColor DarkCyan
Write-Host ""
Write-Host "   [13] $($T.OptLang)" -ForegroundColor Cyan
Write-Host "   [0]  $($T.Opt0)" -ForegroundColor Red
Write-Host ""
}

══════════════════════════════════════════════════════════════════════════


# FUNZIONI OPERATIVE


══════════════════════════════════════════════════════════════════════════

function Start-SFC {
Write-Banner $T.SfcTitle
sfc /scannow
Write-Host "`n  $($T.SfcDone)" -ForegroundColor Green
Pause-Menu
}
function Start-DISM {
Write-Banner $T.DismTitle
DISM /Online /Cleanup-Image /RestoreHealth
Write-Host "`n  $($T.DismDone)" -ForegroundColor Green
Pause-Menu
}
function Start-CHKDSK {
Write-Banner $T.ChkdskTitle
Write-Host "  $($T.ChkdskWarn)" -ForegroundColor Gray
$choice = Read-Host "n  $($T.ChkdskPrompt)" if ($choice -match $T.ChkdskYesRegex) { chkdsk C: /f /r Write-Host "n  $($T.ChkdskDone)" -ForegroundColor Green
} else {
Write-Host "`n  $($T.ChkdskCancel)" -ForegroundColor Yellow
}
Pause-Menu
}
function Start-OptimizeDrives {
Write-Banner $T.OptDriveTitle
Write-Host "  $($T.OptDriveRun)" -ForegroundColor Gray
Optimize-Volume -DriveLetter C -Verbose
Write-Host "`n  $($T.OptDriveDone)" -ForegroundColor Green
Pause-Menu
}
function Start-Cleanup {
Write-Banner $T.CleanTitle
Write-Host "  $($T.CleanStep1)" -ForegroundColor Gray
Remove-Item -Path "$env:TEMP*" -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "  $($T.CleanStep2)" -ForegroundColor Gray
Remove-Item -Path "C:\Windows\Temp*" -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "  $($T.CleanStep3)" -ForegroundColor Gray
Remove-Item -Path "C:\Windows\Prefetch*" -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "  $($T.CleanStep4)" -ForegroundColor Gray
Clear-RecycleBin -Force -ErrorAction SilentlyContinue
Write-Host "`n  $($T.CleanDone)" -ForegroundColor Green
Pause-Menu
}
function Start-WindowsUpdateCleanup {
Write-Banner $T.WuTitle
Write-Host "  $($T.WuStep1)" -ForegroundColor Gray
Stop-Service -Name wuauserv -Force -ErrorAction SilentlyContinue
Stop-Service -Name bits -Force -ErrorAction SilentlyContinue
Write-Host "  $($T.WuStep2)" -ForegroundColor Gray
Remove-Item -Path "C:\Windows\SoftwareDistribution\Download*" -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "  $($T.WuStep3)" -ForegroundColor Gray
Start-Service -Name bits -ErrorAction SilentlyContinue
Start-Service -Name wuauserv -ErrorAction SilentlyContinue
Write-Host "`n  $($T.WuDone)" -ForegroundColor Green
Pause-Menu
}
function Start-WingetUpdate {
Write-Banner $T.WingetTitle
if (Get-Command winget -ErrorAction SilentlyContinue) {
Write-Host "  $($T.WingetRun)n" -ForegroundColor Gray winget upgrade --all --accept-source-agreements --accept-package-agreements Write-Host "n  $($T.WingetDone)" -ForegroundColor Green
} else {
Write-Host "  $($T.WingetErr)" -ForegroundColor Red
}
Pause-Menu
}
function Start-StoreReset {
Write-Banner $T.StoreTitle
Write-Host "  $($T.StoreRun)" -ForegroundColor Gray
Start-Process "wsreset.exe" -Wait
Write-Host "`n  $($T.StoreDone)" -ForegroundColor Green
Pause-Menu
}
function Start-NetworkReset {
Write-Banner $T.NetTitle
netsh winsock reset | Out-Null
netsh int ip reset | Out-Null
ipconfig /release | Out-Null
ipconfig /renew | Out-Null
ipconfig /flushdns | Out-Null
Write-Host "  $($T.NetDone)" -ForegroundColor Green
Write-Host "  $($T.NetWarn)" -ForegroundColor Yellow
Pause-Menu
}
function Start-EnergyReport {
Write-Banner $T.EnergyTitle
$desktopPath = [Environment]::GetFolderPath("Desktop")
$batteryPath = "$desktopPath\Report-Battery.html"
$energyPath = "$desktopPath\Report-Energy.html"
Write-Host "  $($T.EnergyStep1)" -ForegroundColor Gray
powercfg /batteryreport /output "$batteryPath" | Out-Null
Write-Host "  $($T.EnergyStep2)" -ForegroundColor Gray
powercfg /energy /output "$energyPath" | Out-Null
Write-Host "`n  $($T.EnergyDone)" -ForegroundColor Green
if (Test-Path $batteryPath) { Write-Host "      -> $batteryPath" -ForegroundColor Cyan }
if (Test-Path $energyPath)  { Write-Host "      -> $energyPath" -ForegroundColor Cyan }
Pause-Menu
}
function Start-SystemInfo {
Write-Banner $T.SysTitle
$cs = Get-CimInstance Win32_ComputerSystem
$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor
$gpu = Get-CimInstance Win32_VideoController
$bios = Get-CimInstance Win32_Bios
Write-Host ("  {0,-22} : {1} {2}" -f $T.SysManuf, $cs.Manufacturer, $cs.Model) -ForegroundColor White
Write-Host ("  {0,-22} : {1} (Build {2})" -f $T.SysOS, $os.Caption, $os.BuildNumber) -ForegroundColor White
Write-Host ("  {0,-22} : {1}" -f $T.SysCPU, $cpu.Name) -ForegroundColor White
Write-Host ("  {0,-22} : {1}" -f $T.SysGPU, ($gpu.Name -join " / ")) -ForegroundColor White
Write-Host ("  {0,-22} : {1} GB" -f $T.SysRAM, [math]::Round($cs.TotalPhysicalMemory / 1GB, 2)) -ForegroundColor White
Write-Host ("  {0,-22} : {1}" -f $T.SysBIOS, $bios.SerialNumber) -ForegroundColor White
Pause-Menu
}
function Start-FullMaintenance {
Write-Banner $T.FullTitle
$steps = @(
@{ Name = $T.FullStep1; Action = {
Remove-Item "$env:TEMP*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "C:\Windows\Temp*" -Recurse -Force -ErrorAction SilentlyContinue
Clear-RecycleBin -Force -ErrorAction SilentlyContinue
}},
@{ Name = $T.FullStep2; Action = {
Stop-Service wuauserv -Force -ErrorAction SilentlyContinue
Remove-Item "C:\Windows\SoftwareDistribution\Download*" -Recurse -Force -ErrorAction SilentlyContinue
Start-Service wuauserv -ErrorAction SilentlyContinue
}},
@{ Name = $T.FullStep3; Action = {
DISM /Online /Cleanup-Image /RestoreHealth | Out-Null
}},
@{ Name = $T.FullStep4; Action = {
sfc /scannow | Out-Null
}},
@{ Name = $T.FullStep5; Action = {
Optimize-Volume -DriveLetter C -ErrorAction SilentlyContinue
}},
@{ Name = $T.FullStep6; Action = {
netsh winsock reset | Out-Null
ipconfig /flushdns | Out-Null
}}
)
for ($i = 0; $i -lt $steps.Count; $i++) {
$percent = [math]::Round((($i) / $steps.Count) * 100)
Write-Progress -Activity $T.FullProg -Status $steps[$i].Name -PercentComplete $percent
Write-Host ("  [{0}/{1}] {2}..." -f ($i + 1), $steps.Count, $steps[$i].Name) -ForegroundColor Cyan
& $steps[$i].Action
}
Write-Progress -Activity $T.FullProg -Completed
Write-Host "`n  ╔══════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host ("  ║ {0,-64} ║" -f ("           " + $T.FullBox1)) -ForegroundColor Green
Write-Host ("  ║ {0,-64} ║" -f ("     " + $T.FullBox2)) -ForegroundColor White
Write-Host "  ╚══════════════════════════════════════════════════════════════════╝" -ForegroundColor Green
Pause-Menu
}

# Avvio con selezione lingua

Select-Language

#Loop Principale

do {
Show-Menu
$choice = Read-Host "  $($T.SelectOpt)"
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
'13' { Select-Language }
'0'  {
Clear-Host
Write-Host "n  $($T.ExitMsg)n" -ForegroundColor Cyan
Start-Sleep -Seconds 1
}
default {
Write-Host "`n  $($T.InvalidOpt)" -ForegroundColor Red
Start-Sleep -Seconds 1
}
}
} while ($choice -ne '0')

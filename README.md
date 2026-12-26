# 🚀 OttimizzaPC - PowerShell Tool

Uno strumento interattivo da riga di comando scritto in PowerShell per eseguire la manutenzione, la diagnostica e la pulizia rapida di Windows in un unico posto.

## 📸 Anteprima

### Selezione Lingua (IT / EN / FR / ES)

<img width="898" height="762" alt="Screenshot 2026-12-26 214630" src="https://github.com/user-attachments/assets/163fe6c3-562e-463a-9940-678ba3d202a5" />

### Menu Principale

<img width="898" height="750" alt="Screenshot 2026-12-26 214613" src="https://github.com/user-attachments/assets/312869b0-35d8-4976-85bd-f0c35e748cd6" />

## ⚡ Avvio Rapido (Senza scaricare file)

Puoi avviare lo script direttamente in memoria senza salvare nulla sul PC:

1. Fai clic destro sul pulsante **Start** di Windows e seleziona **Terminale (Admin)** o **Windows PowerShell (Amministratore)**.
2. Incolla il seguente comando e premi **Invio**:

```powershell
irm https://raw.githubusercontent.com/mohammedbao303/OttimizzaPC/refs/heads/main/OttimizzaPC.ps1 | iex
```

---

## 🛠️ Funzionalità incluse

Il menu interattivo offre 9 strumenti di manutenzione:

* **[1] Ripara file di sistema (SFC):** Esegue `sfc /scannow` per individuare e ripristinare eventuali file di sistema danneggiati.
* **[2] Ripara immagine Windows (DISM):** Ripara l'immagine di sistema tramite `DISM /Online /Cleanup-Image /RestoreHealth`.
* **[3] Controlla disco (CHKDSK):** Programma una scansione approfondita del disco `C:` al riavvio successivo per correggere errori del file system e settori danneggiati.
* **[4] Pulisci file temporanei:** Svuota le cartelle temporanee dell'utente (`%TEMP%`) e di sistema (`C:\Windows\Temp`).
* **[5] Resetta connessione di rete:** Reimposta il catalogo Winsock, lo stack TCP/IP e svuota la cache DNS.
* **[6] Report consumo energia:** Genera una diagnostica dettagliata sull'efficienza energetica salvando il file in `C:\Windows\system32\energy-report.html`.
* **[7] Informazioni sistema:** Mostra rapidamente nome del dispositivo, versione di Windows, seriale del BIOS, modello e processore.
* **[8] Pulizia Windows Update:** Arresta il servizio di aggiornamento, elimina i file temporanei scaricati in `SoftwareDistribution\Download` e riavvia il servizio.
* **[9] Esegui TUTTA la manutenzione:** Avvia in sequenza automatica `SFC`, `DISM`, pulizia `TEMP`, reset della rete e pulizia di `Windows Update`.

---

## 💻 Installazione locale (Alternativa)

Se preferisci salvare lo script sul tuo computer:

1. Scarica il file [`OttimizzaPC.ps1`](https://github.com).
2. Apri **PowerShell come Amministratore**.
3. Consenti l'esecuzione temporanea degli script:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   ```
4. Spostati nella cartella del file ed eseguilo:
   ```powershell
   .\OttimizzaPC.ps1
   ```

## 📋 Requisiti

* **Sistema Operativo:** Windows 10 / Windows 11
* **Permessi:** Privilegi di **Amministratore** richiesti all'avvio

---

*Creato da **Mohammed Bao***

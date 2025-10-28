### Backup-Strategien: Warum Backups wichtig sind

Wer mit dem Raspberry Pi experimentiert, kennt das Problem: Eine kleine Unachtsamkeit, ein defekter USB-Stick, oder ein fehlerhaftes Update – und plötzlich ist das System nicht mehr startfähig. Besonders bei Projekten, die man über Wochen entwickelt hat, kann das schmerzvoll sein.

Backups sind deshalb kein Luxus, sondern Überlebensstrategie. Sie schützen:
- vor Hardwareausfällen (z. B. defekte SD-Karte),
- vor Softwarefehlern oder Fehlkonfigurationen,
- und ermöglichen es, frühere Zustände wiederherzustellen – oft mit einem einzigen Befehl.

Für DOITPi – wo man gerne automatisiert, testet und neu startet – sind Backups Teil des Workflows, nicht ein nachträglicher Gedanke.

***

### Warum BorgBackup?

BorgBackup ist ein mächtiges, aber leichtgewichtiges Backup-Tool, ideal für den Raspberry Pi:
- **Deduplizierung** spart Speicherplatz: identische Dateien oder Datenblöcke werden nur einmal gespeichert.
- **Kompression** reduziert den Platzbedarf weiter.
- **Verschlüsselung** schützt Daten, falls sie extern gespeichert werden.
- **Einfache Wiederherstellung** einzelner Dateien oder ganzer Verzeichnisse.

Kurz gesagt: BorgBackup ist das „Git“ für deine Backups – schnell, effizient und versionsfähig.

***

### Einrichtung von BorgBackup auf dem Raspberry Pi

1. **Installation**
   ```bash
   sudo apt update
   sudo apt install borgbackup
   ```

2. **Backup-Repository anlegen**

   Ideal ist ein externes Laufwerk oder ein Netzwerkspeicher (z. B. NAS).  
   Beispiel:  
   ```bash
   borg init --encryption=repokey /mnt/backup/borg-repo
   ```
   Die Option `--encryption=repokey` sorgt dafür, dass die Daten verschlüsselt abgelegt werden.

3. **Backup erstellen**

   Beispielhaftes Backup des Verzeichnisses `/home`:
   ```bash
   borg create --stats /mnt/backup/borg-repo::$(date +%Y-%m-%d) /home
   ```
   Damit legt Borg einen neuen „Archiv-Snapshot“ mit Datumsnamen an.

4. **Backups prüfen**

   Borg kann die Integrität prüfen:
   ```bash
   borg check /mnt/backup/borg-repo
   ```

5. **Daten wiederherstellen**

   Zum Beispiel, um das Backup in ein temporäres Verzeichnis einzuhängen:
   ```bash
   borg mount /mnt/backup/borg-repo::2025-10-28 /mnt/restore
   ```

6. **Automatisierung**

   In DOITPi lässt sich das leicht über ein Cron-Job oder systemd-Timer automatisieren:
   ```bash
   crontab -e
   ```
   Beispielzeile:
   ```
   0 3 * * * borg create --stats /mnt/backup/borg-repo::$(date +\%Y-\%m-\%d) /home
   ```

***

### Praxistipp für Bildung und Teams

In Kursen oder Makerspaces können alle Teilnehmenden ihr eigenes Repository auf einem gemeinsamen Server nutzen. Das verringert Datenverlust-Risiken und zentralisiert die Verwaltung. Entwickler:innen profitieren zusätzlich davon, weil sich Snapshots leicht vergleichen oder versionieren lassen – ideal für DevOps-Workflows auf dem Raspberry Pi.

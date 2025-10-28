# Automatisierung mit Cron

**Cron** ist ein **mächtiges Werkzeug** für die **Automatisierung wiederkehrender Aufgaben** auf Unix-ähnlichen Systemen wie **Linux** (und damit auch auf dem **Raspberry Pi**).

💡 **Was ist Cron?**

- **Cron-Jobs** sind **zeitgesteuerte Aufgaben**, die vom **Cron-Daemon** im Hintergrund ausgeführt werden.
- **Zwei Hauptbestandteile**:
  - **Zeitplan**: Wann und wie oft die Aufgabe ausgeführt wird (z. B. täglich um 3 Uhr morgens).
  - **Befehl/Skript**: Die eigentliche Aktion (z. B. Backup erstellen, Datenbank bereinigen).

---

## ⏰ **Wie funktioniert Cron?**

Cron-Jobs werden in der **Crontab-Datei** konfiguriert:

| **Bestandteil**       | **Beschreibung**                                                                                     |
|-----------------------|-------------------------------------------------------------------------------------------------|
| **Zeitplan**          | Definiert **wann** der Job ausgeführt wird (z. B. `0 3 * * *` für täglich um 3 Uhr).         |
| **Befehl/Skript**     | Definiert **was** ausgeführt wird (z. B. `/home/pi/backup.sh`).                               |
| **Crontab-Datei**     | Speichert alle Cron-Jobs (aufrufbar mit `crontab -e`).                                          |

💬 **Beispiel für einen Cron-Job**:

```bash
# Tägliches Backup um 3 Uhr morgens
0 3 * * * /home/pi/backup.sh
```

---

## 🎓 **Warum Cron für DOITPi?**

Cron ist **ideal für DOITPi-Nutzer:innen** (Bildung, Entwickler:innen, Lernende), um **Routineaufgaben zu automatisieren**:

| **Anwendung**               | **Beispiel**                                                                                     |
|-----------------------------|-------------------------------------------------------------------------------------------------|
| **System-Updates**          | Automatische Updates für das Betriebssystem.                                                   |
| **Backups**                 | Regelmäßige Sicherung wichtiger Daten.                                                         |
| **IoT-Skripte**             | Automatisches Ausführen von Sensor-Skripten.                                                   |
| **Datenbank-Wartung**       | Regelmäßige Bereinigung oder Optimierung von Datenbanken.                                     |

💡 **Vorteile**:

- **Zeitersparnis**: Kein manuelles Eingreifen nötig.
- **Zuverlässigkeit**: Aufgaben werden **pünktlich und automatisch** ausgeführt.
- **Praktische Lernerfahrung**: Ideal, um **Linux und DevOps-Tools** kennenzulernen.

---

## 🛠 **Cron in der Praxis mit DOITPi**

### **1. Crontab-Datei bearbeiten**

```bash
crontab -e
```

### **2. Cron-Job hinzufügen**

Füge eine Zeile im Format `Minute Stunde Tag Monat Wochentag Befehl` hinzu:

```bash
# Beispiel: Skript jeden Tag um 12 Uhr mittags ausführen
0 12 * * * /home/pi/mein_skript.sh
```

### **3. Cron-Jobs anzeigen**

```bash
crontab -l
```

---

## 🔐 **Praxistipps für Cron**

| **Tipp**                                  | **Beschreibung**                                                                                     |
|-------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Logdateien prüfen**                     | Cron-Jobs schreiben Logs in `/var/log/syslog`.                                                 |
| **Umgebungsvariablen setzen**            | Nutze `SHELL=/bin/bash` und `PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin`.  |
| **Fehlerbehandlung**                      | Leite Fehlerausgaben um (z. B. `* * * * * /pfad/zum/skript.sh >> /pfad/zur/logdatei.log 2>&1`). |

---

## ❓ **Häufige Fragen zu Cron**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Wie bearbeite ich die Crontab-Datei?**   | Mit `crontab -e`.                                                                              |
| **Kann ich Cron-Jobs für andere Benutzer anlegen?** | Ja, mit `sudo crontab -u benutzername -e`.                                                   |
| **Wie teste ich einen Cron-Job?**          | Nutze `cron -f` im Debug-Modus oder führe das Skript manuell aus.                              |
| **Was tun, wenn ein Cron-Job nicht funktioniert?** | Prüfe die Logs in `/var/log/syslog` und die Berechtigungen des Skripts.                     |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Cron-Grundlagen](link-zu-cron-grundlagen)**: Zeitpläne und Befehle verstehen.
- **[Cron und Backups](link-zu-cron-backups)**: Automatische Datensicherung einrichten.
- **[Cron und IoT](link-zu-cron-iot)**: IoT-Skripte mit Cron automatisieren.
- **[Cron und DevOps](link-zu-cron-devops)**: Cron in DevOps-Workflows integrieren.

---

**💡 Warum Cron mit DOITPi?**

- **Einfachheit**: Cron-Jobs sind **einfach zu konfigurieren** – ideal für Einsteiger:innen.
- **Flexibilität**: Von **System-Updates** bis **IoT-Skripten** – Cron automatisiert alles.
- **Praktisch**: Perfekt für **Bildung, Makerspaces und DevOps-Projekte**!

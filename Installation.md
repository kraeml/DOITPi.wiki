# Raspberry Pi: Vorgefertigtes Image installieren und konfigurieren

**Ziel:** Diese Anleitung führt dich **Schritt für Schritt** durch die Installation eines **vorkonfigurierten Raspberry Pi-Images** – von Download bis zum ersten Start. **Alle Einstellungen** (Hostname, WLAN, SSH, Sprache, Tastatur, Zeitzone) werden direkt im **Raspberry Pi Imager** vorgenommen.

💡 **Zielgruppe:**

- **Kurs-Teilnehmende** und **Einsteiger:innen** mit Grundkenntnissen.

---

## ⚠️ **WICHTIGER HINWEIS: DATENVERLUST AUF DER SD-KARTE!**

**Bevor du fortfährst:**

- **Alle Daten auf der ausgewählten microSD-Karte werden unwiderruflich gelöscht!**
- **Sichere alle wichtigen Dateien** von der Karte, falls vorhanden.
- **Stelle sicher, dass du die richtige Karte ausgewählt hast** – der Raspberry Pi Imager zeigt dir den **genauen Namen und die Größe** der Karte an (z. B. `SanDisk Ultra 32GB`).
- **Verwende keine Karte mit persönlichen Daten** – nutze ausschließlich eine **leere oder speziell für den Pi vorgesehene Karte**.

💡 **Beispiel im Imager:**

Wenn du im Raspberry Pi Imager eine Karte mit dem Namen **"SanDisk Ultra 32GB"** auswählst, wird **alles auf dieser Karte gelöscht** – auch Fotos, Dokumente oder andere Projekte!

---

## 📋 **Voraussetzungen**

| **Kategorie**       | **Details**                                                                                     |
|----------------------|-------------------------------------------------------------------------------------------------|
| **Hardware**         | - microSD-Karte (**mind. 32 GB**, empfohlen: *SanDisk Ultra A1* oder *Samsung EVO Plus*).<br>- Raspberry Pi (kompatibles Modell: Pi 3/4/5 oder Zero 2 W).<br>- PC/Laptop mit **Kartenleser** und Internetzugang. |
| **Software**         | - [Raspberry Pi Imager (offiziell)](https://www.raspberrypi.com/software/).<br>- **Entpack-Tool** (z. B. 7-Zip, WinRAR, macOS Finder). |

---

## 📥 **Image herunterladen und entpacken**

1. Lade das Image von GitHub herunter:
   [DOITPi Image (latest release)](https://github.com/kraeml/DOITPi/releases/latest)
2. Öffne den Link und lade das **ZIP-Artifact** herunter (ggf. GitHub-Login erforderlich).
3. **Entpacke die ZIP-Datei** – es entsteht eine `.img`-Datei (z. B. `doitpi.img`).
   **Wichtig:** Notiere den **Speicherort** der `.img`-Datei.

---

## 💻 **Raspberry Pi Imager installieren und starten**

1. Lade den Imager von der [offiziellen Website](https://www.raspberrypi.com/software/) herunter.
2. Installiere und starte das Programm.

![Pi Imager](./pictures/01_piimager_screenshot.png)

---

## 📁 **Image auf microSD-Karte schreiben & konfigurieren**

Siehe auch: [Raspberry Pi Dokumentation](https://www.raspberrypi.com/documentation/computers/getting-started.html#installing-the-operating-system)

1. Lege die microSD-Karte in den PC ein.
2. Im Imager:
   - Klicke auf **"Betriebssystem wählen"** -> **"Benutzerdefiniertes Image verwenden"** -> Wähle die `.img`-Datei.  
   ![Choose user image](./pictures/02_piimager_screenshot.png)
   - Klicke auf **"Speicher wählen"** -> Wähle die microSD-Karte.  
   ![Choose sd card](./pictures/05_piimager_screenshot.png)

3. **Klicke auf Next**, um die **erweiterten Einstellungen** zu bearbeiten.

![Einstellungen Bearbeiten](./pictures/06_piimager_screenshot.png)

---

## ⚙️ **Erweiterte Einstellungen festlegen**

| **Einstellung**       | **Wert**                     | **Hinweis**                                                                                     |
|------------------------|------------------------------|-------------------------------------------------------------------------------------------------|
| **Hostname**           | `piXY` (z. B. `pi01`)        | `XY` = Kursnummer.                                                                              |
| **Benutzername**       | Individuell (z. B. `pi`)     | **Nicht** `pi` + `raspberry` belassen!                                                         |
| **Passwort**           | **Sicheres Passwort**        | Mind. 8 Zeichen, Sonderzeichen verwenden.                                                     |
| **SSH aktivieren**     | Häkchen setzen              | **Unbedingt aktivieren!**                                                                      |
| **WLAN**              | SSID + Passwort             | Land: `DE` (Deutschland).                                                                       |
| **Zeitzone**           | `Europe/Berlin`              |                                                                                                 |
| **Tastaturlayout**     | `de` (Deutsch)               |                                                                                                 |
| **Sprache**            | `de_DE.UTF-8`                |                                                                                                 |
| **Telemetry**          | deaktivieren                 | Telemetriedaten in der Schule sind schwierig.                                                  |

![Erweiterte Einstellungen festlegen Tab Genral](./pictures/07_piimager_screenshot.png)

![Erweiterte Einstellungen festlegen Tab Services](./pictures/08_piimager_screenshot.png)

![Erweiterte Einstellungen festlegen Tab Options](./pictures/09_piimager_screenshot.png)

Siehe auch: [Raspberry Pi Dokumentation – Erweiterte Optionen](https://www.raspberrypi.com/documentation/computers/getting-started.html#advanced-options)

**Bestätige mit "Speichern" und "YES"**.

---

## 💾 **Image schreiben**

1. Bestätigen mit einen Klicke auf **"YES"**.
2. **Warte ab**, bis der Vorgang abgeschlossen ist (Dauer: 10–30 Minuten).
   **⚠️ Warnung:** Unterbreche den Prozess **nicht**!

![Speichern und Bestätigen](./pictures/10_piimager_screenshot.png)

---

## 🔌 **Raspberry Pi starten & verbinden**

Siehe auch: [Raspberry Pi Dokumentation – Erste Schritte](https://www.raspberrypi.com/documentation/computers/getting-started.html#set-up-your-raspberry-pi)

1. Stecke die microSD-Karte in den spannungslosen Pi.
2. **Stromversorgung anschließen** – der Pi startet automatisch.
3. **Warte 1–2 Minuten**, bis der Pi hochgefahren ist.

---

## 🖥️ **Verbindung per SSH herstellen**

Öffne ein Terminal (Linux/macOS) oder **PuTTY** (Windows) und verbinde dich:

```bash
ssh pi@piXY.local  # Beispiel: ssh pi@pi01.local
```

- **Benutzername:** Dein gewählter Name (Standard: `pi`).
- **Passwort:** Das von dir gesetzte Passwort.

💡 **Tipp:** Falls die Verbindung scheitert:

- Prüfe die **Netzwerkverbindung** (`ping piXY.local`).
- Kontrolliere, ob **SSH aktiviert** wurde.

---

## 🔄 **Erste Schritte: System aktualisieren**

Führe **sofort** nach dem Login ein Update durch:

```bash
sudo apt update && sudo apt full-upgrade -y
sudo reboot  # Neustart, um Änderungen zu übernehmen.
```

---

## ❓ **Fehlerbehebung**

| **Problem**               | **Lösung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Keine SSH-Verbindung**  | - Pi neu starten.<br>- SSH-Einstellungen prüfen (`Strg+Shift+X`).                              |
| **Kein WLAN**            | - SSID/Passwort auf Tippfehler prüfen.<br>- Land auf `DE` setzen.                              |
| **Pi startet nicht**     | - microSD-Karte neu beschreiben.<br>- Stromversorgung prüfen.                                   |

---

## 🔒 **Sicherheitshinweise**

- **Passwort ändern** (falls noch nicht geschehen):
  
  ```bash
  passwd
  ```

- **SSH absichern:**
  - Schlüsselbasierte Authentifizierung einrichten (optional).
  - Standard-Port 22 ändern (für Fortgeschrittene).

### 🔄 System-Updates durchführen

**📌 Wichtig für Lehrkräfte**:
Führe Updates **nicht während des Unterrichts** durch – gleichzeitig aktualisierende Raspberry Pis können das Schulnetzwerk überlasten.

**Empfohlener Zeitpunkt**:

- **Nach Schulschluss** oder in den Pausen.

**Befehl**:
```bash
sudo apt update && sudo apt full-upgrade -y
```

**💡 Tipp**:

- **Dokumentation**: [Raspberry Pi – Software-Updates](https://www.raspberrypi.com/documentation/computers/os.html#updating-your-system)

---

## 📚 **Nützliche Ressourcen**

- [Raspberry Pi Imager – Offizielle Doku](https://www.raspberrypi.com/documentation/computers/getting-started.html)
- [GitHub Artifacts – Download-Hilfe](https://docs.github.com/actions/managing-workflow-runs/downloading-workflow-artifacts)
- [SSH unter Windows (PuTTY)](https://www.chiark.greenend.org.uk/~sgtatham/putty/)
- [Kleine PuTTY-Anleitung für Anfänger](https://bits-meet-bytes.de/kleine-putty-anleitung-fuer-einsteiger)

---

**Fertig!** Dein Raspberry Pi ist jetzt **einsatzbereit** und für den Kurs **einheitlich konfiguriert**. 🎉

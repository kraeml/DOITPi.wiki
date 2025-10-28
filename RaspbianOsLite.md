# Raspberry Pi OS Lite

**Raspberry Pi OS Lite** ist die **minimalistische Version** des offiziellen Betriebssystems für den Raspberry Pi. Es basiert auf **Debian Linux**, verzichtet jedoch **komplett auf eine grafische Benutzeroberfläche** und wird **ausschließlich über die Kommandozeile (CLI)** gesteuert.

💡 **Vorteile von Raspberry Pi OS Lite:**

- **Ressourcenschonend**: Maximale Performance durch Verzicht auf grafische Oberflächen.
- **Headless-Betrieb**: Ideal für Projekte **ohne Monitor, Tastatur oder Maus** (z. B. IoT-Sensoren, Server, Automatisierungen).
- **Schneller Start**: Optimiert für **schnelle Boot-Zeiten** und effiziente Nutzung der Hardware.

---

## 🎯 **Zielgruppen und Anwendungsfälle**

Raspberry Pi OS Lite ist besonders geeignet für:

| **Zielgruppe**            | **Nutzen**                                                                                     |
|---------------------------|-----------------------------------------------------------------------------------------------|
| **Bildungseinrichtungen** | Unterricht von **Linux-, DevOps- und IoT-Grundlagen** ohne zusätzliche Hardware (Monitore, Tastaturen). |
| **Entwickler:innen**      | **Schlanke, sofort einsatzbereite Umgebung** für Prototypen, Automatisierungsskripte und IoT-Setups. |
| **Lernende**              | **Praktische Linux-Erfahrung** durch direkte Arbeit mit der Kommandozeile und Embedded-Systemen. |

---

## 🔧 **Technische Merkmale**

Raspberry Pi OS Lite bietet:

| **Feature**               | **Beschreibung**                                                                                     |
|---------------------------|-----------------------------------------------------------------------------------------------------|
| **Kommandozeilen-Steuerung** | Volle Kontrolle über **Terminal-Befehle** (z. B. `ssh`, `bash`, `python3`).                        |
| **Netzwerkunterstützung** | Integrierte Tools für **LAN/WLAN, SSH, VPN** und Remote-Zugriff.                                    |
| **GPIO-Hardwaresteuerung** | Direkte Ansteuerung von **Sensoren, Aktoren und elektronischen Schaltungen**.                     |
| **Minimale Systemanforderungen** | Läuft auf **allen Raspberry Pi-Modellen** (ab Pi 3) und benötigt **mindestens 8 GB SD-Karte** (empfohlen: 32 GB). |

💬 **Tipp für DOITPi-Nutzer:innen**:

Raspberry Pi OS Lite ist die **ideale Basis** für DOITPi, da es **schnell, flexibel und ressourcenschonend** ist – perfekt für DevOps- und IoT-Projekte!

---

## 🚀 **Installation und Erste Schritte**

### **1. Image herunterladen**

- Aktuelles **Raspberry Pi OS Lite**-Image von der [offiziellen Raspberry Pi-Website](https://www.raspberrypi.com/software/operating-systems/) herunterladen.

### **2. Image auf SD-Karte flashen**

- **Empfohlenes Tool**: [Raspberry Pi Imager](https://www.raspberrypi.com/software/)
  - SD-Karte auswählen (mind. **8 GB**, besser **32 GB**).
  - Image auswählen und flashen.

### **3. Raspberry Pi starten**

- SD-Karte einstecken, Strom anschließen.
- **Headless-Setup** (ohne Monitor):
  - **SSH aktivieren**: Lege eine leere Datei namens `ssh` im `boot`-Verzeichnis der SD-Karte an.
  - **WLAN konfigurieren** (optional): Erstelle eine `wpa_supplicant.conf`-Datei im `boot`-Verzeichnis.

### **4. Verbindung herstellen**

- **Per SSH** (empfohlen):

```bash
  ssh <dein-username>@<deine-pi-ip-adresse>
```

- **Per Terminal**: Direkt am Raspberry Pi (falls Monitor/Tastatur angeschlossen).

---

## ❓ **Häufige Fragen**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Wofür eignet sich Raspberry Pi OS Lite?** | Ideal für **Server, IoT-Projekte, Automatisierungen** und alle Anwendungen, die **keine GUI** benötigen. |
| **Kann ich später eine GUI nachinstallieren?** | Ja, mit `sudo apt install raspberrypi-ui-mods` (benötigt jedoch mehr Ressourcen).               |
| **Welche Raspberry Pi-Modelle werden unterstützt?** | **Alle Modelle ab Raspberry Pi 3** (inkl. Pi 4 und Pi 5).                                       |
| **Wie finde ich die IP-Adresse meines Pis?**  | Mit `hostname -I` (auf dem Pi) oder über den Router.                                            |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[DOITPi installieren](link-zu-doitpi-installation)**: Schritt-für-Schritt-Anleitung für die Einrichtung.
- **[Headless-Setup vertiefen](link-zu-headless-setup)**: SSH, WLAN und Remote-Zugriff konfigurieren.
- **[IoT-Projekte starten](link-zu-iot-projekten)**: Sensoren ansteuern, Node-RED nutzen und Daten sammeln.

---

**💡 Warum Raspberry Pi OS Lite für DOITPi?**

- **Schlank und schnell**: Keine unnötigen Programme – volle Kontrolle über die Ressourcen.
- **Perfekt für DevOps/IoT**: Ideal für **Docker, Ansible, MQTT** und andere Tools, die DOITPi mitbringt.
- **Lernfreundlich**: Command-Line-Skills sind essenziell für Linux- und Embedded-Entwicklung!

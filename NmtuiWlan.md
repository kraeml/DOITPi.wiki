# 📶 DOITPi: WLAN mit `nmtui` einrichten – Aktualisierte Anleitung (2025)

**Ziel**: Lerne, wie du **in 5 Minuten** dein WLAN (z. B. `wlan0`) auf dem Raspberry Pi mit DOITPi über das **textbasierte Tool `nmtui`** konfigurierst – **sicher, aktuell und ohne komplexe Befehle**!
**Zielgruppe**: Einsteiger:innen (Schüler:innen, Lehrkräfte), Maker und Entwickler:innen, die eine **schnelle, terminalbasierte Lösung** für **DOITPi (2025)** suchen.
**Motivation**: Ideal für **Bildungsumgebungen**, Projekte ohne grafische Oberfläche oder Headless-Betrieb (z. B. IoT-Geräte). Diese Anleitung ist **kompatibel mit Raspberry Pi OS Bullseye und neuer** sowie DOITPi v2025+.

---

## ⚠️ **WICHTIGE HINWEISE (2025)**

- **NetworkManager-Voraussetzung**: `nmtui` funktioniert **nur**, wenn `NetworkManager` installiert und aktiv ist.

  ```bash
  sudo apt policy network-manager                      # Prüfen
  sudo apt update && sudo apt install network-manager  # Installation
  sudo systemctl enable --now NetworkManager           # Dienst starten
  ```

- **Sicherheit**:
  - Speichere WLAN-Passwörter **niemals** in Klarschrift-Skripten!
  - Nutze **ausschließlich die interaktive Eingabe** in `nmtui`.
- **Interface-Namen**: Prüfe mit `ip a`, ob dein WLAN-Interface `wlan0` heißt (moderne Systeme nutzen z. B. `wlp2s0`).
- **DOITPi-Kompatibilität**: Getestet mit **DOITPi v2025+** und Raspberry Pi OS **Bullseye/Bookworm**.

🎓 **Für Lehrkräfte**:

- Eignet sich für **Kurse ab Klasse 8** (Themen: Netzwerksicherheit, Linux-Grundlagen, IoT).
- **Lernziele**: Umgang mit Terminal-Tools, WLAN-Konfiguration, Problembehebung, Sicherheitsbewusstsein.
- **Tipp**: Kombiniere die Übung mit einem **IoT-Projekt** (z. B. Sensor-Datenübertragung via WLAN) und diskutiere **Sicherheitsrisiken** (z. B. offene Netzwerke, Passwortspeicherung).

---

## 📋 **Systemvoraussetzungen (2025)**

| Komponente          | Details                                  |
|----------------------|------------------------------------------|
| Hardware             | Raspberry Pi (mit WLAN-Modul, z. B. Pi 4/5) |
| Betriebssystem       | DOITPi v2025+ oder Raspberry Pi OS **Bullseye/Bookworm** |
| Netzwerk             | WLAN-Router mit bekannter SSID/Passwort (WPA2/WPA3) |
| Terminalzugriff      | SSH oder direktes Terminal              |
| Software             | `NetworkManager` (installiert und aktiv) |

---

## 🛠️ **Schritt-für-Schritt-Anleitung**

### **1. NetworkManager installieren und prüfen**

1. **Installation** (falls nicht vorhanden):

   ```bash
   sudo apt update && sudo apt install network-manager -y
   ```

2. **Dienst starten und aktivieren**:

   ```bash
   sudo systemctl enable --now NetworkManager
   ```

3. **Status prüfen**:

   ```bash
   systemctl status NetworkManager  # Sollte "active (running)" anzeigen
   ```

---

### **2. WLAN-Verbindung herstellen (wenn SSID sichtbar)**

1. **`nmtui` starten**:

   ```bash
   sudo nmtui
   ```

2. **"Verbindung aktivieren"** -> WLAN auswählen (z. B. `MeinSSID`) -> Passwort eingeben (`strengGeheim`).
3. **Verbindung testen**:

   ```bash
   ping -c 2 www.heise.de  # Kurzer Internet-Check
   ```

---

### **3. WLAN manuell hinzufügen (falls SSID nicht sichtbar)**

1. In `nmtui` -> **"Verbindung bearbeiten"** -> **"Hinzufügen"**.
2. **Details eingeben**:
   - **Name**: `MeinSSID`
   - **Gerät**: `wlan0` (oder dein Interface)
   - **SSID**: `MeinSSID`
   - **Sicherheit**: `WPA & WPA2 Personal`
   - **Passwort**: `strengGeheim` (interaktiv eingeben!)
3. **Speichern und aktivieren**.

---

## 🔧 **Alternative Methoden (für Fortgeschrittene)**

| Methode               | Befehl/Tool                          | Use Case                                  |
|-----------------------|--------------------------------------|-------------------------------------------|
| **`nmcli` (CLI)**     | `nmcli dev wlan0 connect MeinSSID password strengGeheim` | Automatisierung, Skripte                 |
| **Konfigurationsdatei** | `/etc/NetworkManager/system-connections/` | Manuelle Backups, Versionierung          |
| **`wpa_supplicant`**  | `/etc/wpa_supplicant/wpa_supplicant.conf` | Legacy-Systeme, minimale Installationen |

💡 **Tipp**: Für **automatisierte Setups** (z. B. Schulungsräume) empfiehlt sich die Verwendung von **vorkonfigurierten `NetworkManager`-Profilen**.

---

## ❓ **Erweiterte Fehlerbehebung (2025)**

| Problem                          | Lösung                                  |
|----------------------------------|-----------------------------------------|
| WLAN nicht sichtbar              | `sudo iwlist wlan0 scan` (SSID prüfen)  |
| Verbindung bricht ab             | Router-Einstellungen: **MAC-Filter**, **DHCP-Lease** prüfen |
| Keine IP-Adresse                 | `sudo dhclient wlan0` (manuell anfordern) |
| `nmtui` stürzt ab               | `journalctl -u NetworkManager` (Logs prüfen) |
| Statische IP benötigt            | In `nmtui` unter **"IPv4-Konfiguration"** manuell setzen |

🔍 **Diagnose-Tools**:

```bash
journalctl -u NetworkManager -f  # Echtzeit-Logs
nmcli dev status                  # Netzwerkstatus
```

---

## 🤝 **Community & Hilfe (2025)**

- **Fehler melden**: [GitHub Issues (kraeml/DOITPi)](https://github.com/kraeml/DOITPi/issues)
- **Empfohlene Quellen**:
  - [Raspberry Pi WLAN Guide (pimylifeup.com)](https://pimylifeup.com/raspberry-pi-wifi/)

---

## 📚 **Quellen & Weiterlesen**

- [Raspberry Pi OS: Netzwerk](https://www.raspberrypi.com/documentation/computers/os.html#networking)
- [Linux-Bibel: `nmtui` im Detail](https://linux-bibel.at/index.php/2023/09/02/nmcli-und-nmtui-netzwerkkonfiguration-unter-linux-am-terminal/)

---

**🎉 Fertig!** Dein Raspberry Pi mit DOITPi ist jetzt **sicher und aktuell** WLAN-fähig – perfekt für **IoT-Projekte, Schulungen oder Headless-Betrieb**! 🚀

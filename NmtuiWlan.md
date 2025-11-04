# 📶 DOITPi: WLAN mit `nmtui` einrichten – einfach & schnell

**Ziel**: Lerne, wie du **in 5 Minuten** dein WLAN (z. B. `wlan0`) auf dem Raspberry Pi mit DOITPi über das **textbasierte Tool `nmtui`** konfigurierst – **ohne komplexe Befehle**!

**Zielgruppe**: Einsteiger:innen (Schüler:innen, Lehrkräfte), Maker und Entwickler:innen, die eine **schnelle, terminalbasierte Lösung** suchen.

**Motivation**: Ideal für **Bildungsumgebungen**, Projekte ohne grafische Oberfläche oder Headless-Betrieb (z. B. IoT-Geräte).

---

## ⚠️ WICHTIGE HINWEISE

- **Voraussetzung**: `NetworkManager` muss installiert sein (standardmäßig auf DOITPi aktiv).
- **Rechte**: `nmtui` erfordert **`sudo`** – achte auf korrekte Passworteingabe!
- **Gerätename**: Prüfe mit `ip a`, ob dein WLAN-Interface `wlan0` heißt (alternativ z. B. `wlp2s0`).
- **Sicherheit**: Speichere Passwörter **nicht** in Klarschrift in Skripten!

🎓 **Für Lehrkräfte**:

- Eignet sich für **Kurse ab Klasse 8** (Themen: Netzwerke, Linux-Grundlagen).
- **Lernziele**: Umgang mit Terminal-Tools, WLAN-Konfiguration, Problembehebung.
- **Tipp**: Kombiniere die Übung mit einem **IoT-Projekt** (z. B. Sensor-Datenübertragung via WLAN).

---

## 📋 **Voraussetzungen**

| Komponente          | Details                                  |
|----------------------|------------------------------------------|
| Hardware             | Raspberry Pi (mit WLAN-Modul)           |
| Betriebssystem       | DOITPi (oder anderes Linux mit NetworkManager) |
| Netzwerk             | WLAN-Router mit bekannter SSID/Passwort |
| Terminalzugriff      | SSH oder direktes Terminal              |

---

## 🛠️ **Schritt-für-Schritt-Anleitung**

### **1. WLAN-Verbindung herstellen (wenn SSID sichtbar)**

1. **Terminal öffnen** (z. B. mit `Strg+Alt+T` oder über SSH).
2. **`nmtui` starten**:

   ```bash
   sudo nmtui
   ```

3. **Menüauswahl**:
   - Mit **Pfeiltasten** zu **"Verbindung aktivieren"** navigieren → `Enter`.
   - Wähle dein WLAN (z. B. **"MeinSSID"**) aus der Liste → `Enter`.
4. **Passwort eingeben**:
   - Trage **"strengGeheim"** ein → `Enter`.
   - Verbindung wird **automatisch gespeichert und aktiviert**.

5. **Beenden**:
   - Im Hauptmenü **"Beenden"** wählen oder `ESC` drücken.

---

### **2. WLAN manuell hinzufügen (wenn SSID nicht sichtbar)**

1. **`nmtui` starten** (wie oben).
2. **"Verbindung bearbeiten"** auswählen → `Enter`.
3. **"Hinzufügen"** wählen → `Enter`.
4. **Verbindung konfigurieren**:
   - **Name**: `MeinSSID` (frei wählbar).
   - **Gerät**: `wlan0` (oder dein Interface).
   - **Wi-Fi SSID**: `MeinSSID` (exakter Name des WLANs!).
   - **Sicherheit**: `"WPA & WPA2 Personal"` auswählen.
   - **Passwort**: `strengGeheim` eintragen.
5. **Speichern & aktivieren**:
   - Mit `Tab` zu **"OK"** navigieren → `Enter`.
   - Zurück im Hauptmenü: **"Verbindung aktivieren"** → WLAN auswählen.

---

## ❓ **Fehlerbehebung**

| Problem                          | Lösung                                  |
|----------------------------------|-----------------------------------------|
| WLAN wird nicht angezeigt       | Prüfe mit `sudo iwlist wlan0 scan`, ob das Netzwerk in Reichweite ist. |
| Falsches Passwort               | Verbindung löschen (`nmtui` → "Verbindung bearbeiten" → entfernen) und neu anlegen. |
| `nmtui` startet nicht           | NetworkManager installieren: `sudo apt install network-manager`. |
| Verbindung bricht ständig ab    | Prüfe Router-Einstellungen (MAC-Filter, DHCP-Lease). |
| Interface `wlan0` nicht gefunden | Prüfe mit `ip a` den korrekten Gerätenamen (z. B. `wlp2s0`). |

---

## 📌 **Nächste Schritte**

- **WLAN-Status prüfen**:

  ```bash
  ip a show wlan0  # IP-Adresse anzeigen
  ping google.com  # Internetverbindung testen
  ```

- **Automatischer Start**: DOITPi speichert WLAN-Einstellungen **persistent** – nach Neustart wird die Verbindung automatisch hergestellt.
- **Vertiefung**:
  - [DOITPi + Node-RED: IoT-Daten per WLAN senden](https://doitpi.de/node-red-iot)
  - [WLAN als Access Point einrichten (AutoHotspot)](https://doitpi.de/autohotspot)

---

## 🤝 **Community & Hilfe**

- **Fragen?** Besuche unser [DOITPi-Forum](https://forum.doitpi.de).
- **Fehler gefunden?** Melde ihn auf [GitHub](https://github.com/doitpi/issues).

---

**🎉 Fertig!** Dein Raspberry Pi mit DOITPi ist jetzt **WLAN-fähig** – perfekt für **IoT-Projekte, Schulungen oder Headless-Betrieb**! 🚀

---

### **📚 Quellen & Weiterlesen**

- [Linux-Bibel: `nmtui` im Detail](https://linux-bibel.at/index.php/2023/09/02/nmcli-und-nmtui-netzwerkkonfiguration-unter-linux-am-terminal/)
- [SystemPeaker: WLAN mit `nmtui` verwalten](https://systempeaker.com/de/Linux/So-verwalten-Sie-Linux--WLAN--Netzwerke-mit-nmtui-2/)
- [DOITPi-Dokumentation: Netzwerkeinrichtung](https://docs.doitpi.de/netzwerk)

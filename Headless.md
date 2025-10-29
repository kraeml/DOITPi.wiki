# Headless – Raspberry Pi ohne Monitor nutzen

**Headless** bedeutet, den **Raspberry Pi ohne Monitor, Tastatur oder Maus** zu betreiben – also **„kopflos“**.

💡 **Was ist ein Headless-Setup?**

- **Fernzugriff**: Steuerung **per SSH** oder anderen Fernzugriffs-Tools.
- **Einfache Einrichtung**: SD-Karte vorbereiten, Raspberry Pi starten – **fertig**.
- **Netzwerkbasiert**: Alles läuft über die **Netzwerkverbindung**.

---

## 🔌 **Wie funktioniert ein Headless-Setup?**

Ein Headless-Setup ist **einfach und effizient**:

| **Schritt**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **1. System-Image vorbereiten** | SD-Karte mit **Raspberry Pi Imager** oder ähnlichen Tools beschreiben.                        |
| **2. WLAN und SSH konfigurieren** | **WLAN-Zugang** und **SSH-Freischaltung** vorab einrichten.                                    |
| **3. Raspberry Pi starten** | SD-Karte einlegen, Raspberry Pi einschalten – **automatische Netzwerkverbindung**.           |
| **4. SSH-Verbindung herstellen** | Mit `ssh pi@<IP-Adresse>` verbinden – **fertig!**                                              |

💡 **Beispiel**:

```bash
# SSH-Verbindung herstellen
ssh pi@192.168.1.100
```

---

## 🎓 **Warum ist Headless für DOITPi nützlich?**

Headless ist **ideal für Bildung, Entwickler:innen und IoT-Projekte**:

| **Vorteil**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Schnelle Bereitstellung** | Mehrere Raspberry Pis **gleichzeitig** einrichten – perfekt für **Klassen oder Workshops**. |
| **Keine zusätzliche Hardware** | Nur **Netzwerkverbindung** nötig – kein Monitor oder Tastatur.                                  |
| **Automatisierung**      | Ideal für **DOITPi** – SD-Karte vorbereiten, sofort loslegen.                                |

💡 **Anwendungsfälle**:

- **Bildungseinrichtungen**: Schnelle Einrichtung für **Klassensätze**.
- **IoT-Projekte**: **Fernsteuerung** von Sensoren und Aktoren.
- **DevOps**: **Automatisierte Bereitstellung** von Raspberry Pi-Clustern.

---

## 🚀 **Headless in der Praxis mit DOITPi**

### **1. SD-Karte vorbereiten**

- **Raspberry Pi Imager** nutzen, um das **Betriebssystem** auf die SD-Karte zu schreiben.

### **2. WLAN und SSH konfigurieren**

💡 **Beispiel**:

```bash
# WLAN-Konfiguration in der Datei `wpa_supplicant.conf`
network={
    ssid="Dein-WLAN-Name"
    psk="Dein-WLAN-Passwort"
}
```

```bash
# SSH aktivieren (leere Datei `ssh` im Boot-Verzeichnis erstellen)
touch /Volumes/boot/ssh
```

### **3. Raspberry Pi starten**

- SD-Karte einlegen, Raspberry Pi einschalten – **automatische Verbindung zum Netzwerk**.

### **4. SSH-Verbindung herstellen**

```bash
ssh pi@<IP-Adresse-des-Raspberry-Pi>
```

---

## ❓ **Häufige Fragen zu Headless**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Wie finde ich die IP-Adresse meines Raspberry Pi?** | Mit `arp -a` oder im **Router** nachschauen.                                                   |
| **Kann ich Headless auch mit Ethernet nutzen?** | Ja! **Ethernet** funktioniert **ohne zusätzliche Konfiguration**.                             |
| **Was mache ich, wenn die SSH-Verbindung nicht funktioniert?** | **WLAN-Konfiguration** und **SSH-Aktivierung** prüfen.                                         |
| **Kann ich Headless für den Raspberry Pi 4 nutzen?** | Ja! Headless funktioniert mit **allen Raspberry-Pi-Modellen**.                                 |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Headless-Setup einrichten](link-zu-headless-setup)**: Raspberry Pi ohne Monitor vorbereiten.
- **[SSH mit DOITPi](link-zu-ssh)**: Sichere Fernzugriffe einrichten.
- **[Headless für IoT](link-zu-headless-iot)**: Raspberry Pi in IoT-Projekten nutzen.
- **[Headless in der Bildung](link-zu-headless-bildung)**: Klassensätze schnell bereitstellen.

---
**💡 Warum Headless mit DOITPi?**

- **Einfachheit**: Keine **zusätzliche Hardware** nötig – nur Netzwerkverbindung.
- **Flexibilität**: Ideal für **Bildung, IoT und DevOps**.
- **Praktisch**: **Schnelle Bereitstellung** für Projekte und Workshops!

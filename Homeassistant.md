# Home Assistant – Dein persönliches Smart-Home-Betriebssystem

**Home Assistant** ist eine **Open-Source-Plattform** für **Hausautomatisierung** – **lokal, ohne Cloud-Zwang**.

💡 **Was ist Home Assistant?**

- **Lokal und sicher**: Läuft **ohne Cloud** – deine Daten bleiben bei dir.
- **Flexibel**: Unterstützt **tausende Geräte** (Lampen, Steckdosen, Thermostate, Sensoren).
- **Plattformunabhängig**: Läuft auf **Raspberry Pi, Servern und mehr**.

---

## 🏠 **Wie funktioniert Home Assistant?**

Home Assistant **verbindet und steuert** deine Smart-Home-Geräte:

| **Feature**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Geräteintegration**     | Unterstützt **Zigbee, Z-Wave, MQTT, WLAN** und viele mehr.                                     |
| **Weboberfläche**         | **Intuitive Steuerung** – ohne Programmierkenntnisse.                                         |
| **Automatisierung**      | **Regeln und Skripte** für intelligente Abläufe.                                               |
| **YAML & Skripte**       | **Detaillierte Anpassung** für Entwickler:innen.                                               |

💡 **Beispiel**:

- **Lampen steuern** – per App oder automatisch.
- **Temperatur überwachen** – mit Sensoren und Alarmen.
- **Szenarien erstellen** – z. B. „Abwesend“-Modus.

---

## 🎓 **Warum Home Assistant für DOITPi?**

Home Assistant ist **ideal für DOITPi**:

| **Zielgruppe**            | **Nutzen**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Schulen & Hochschulen** | **IoT, Netzwerke und Automatisierung** praxisnah vermitteln.                                  |
| **Entwickler:innen**      | **Eigene Sensoren und Steuerungen** testen (z. B. ESP32, Raspberry Pi).                      |
| **Lernende**              | **Motivierender Einstieg** in Smart Home und Open-Source-Technologien.                         |

💡 **Vorteile**:

- **Praktisch**: **Echte Linux-Praxis** mit modernen Technologien.
- **Offen**: **Modular und erweiterbar** – perfekt für Experimente.
- **Lokal**: **Keine Cloud nötig** – volle Kontrolle über deine Daten.

---

## 🚀 **Home Assistant in der Praxis mit DOITPi**

### **1. Installation auf dem Raspberry Pi**

```bash
# Home Assistant Container installieren
docker run -d --name homeassistant --privileged --restart=unless-stopped -v /path/to/config:/config -p 8123:8123 ghcr.io/home-assistant/home-assistant:stable
```

### **2. Weboberfläche öffnen**

💡 **Tipp**:

- Öffne `http://<IP-Adresse-des-Raspberry-Pi>:8123` im Browser.
- **Ersteinrichtung** mit Assistenten durchführen.

### **3. Geräte hinzufügen**

💡 **Beispiel**:

- **Zigbee-Geräte** mit einem **USB-Stick** (z. B. ConBee) integrieren.
- **MQTT-Sensoren** (z. B. ESP32) anbinden.

---

## ❓ **Häufige Fragen zu Home Assistant**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Kann ich Home Assistant auf dem Raspberry Pi nutzen?** | Ja! Home Assistant läuft **stabil** auf dem Raspberry Pi.                                      |
| **Welche Geräte werden unterstützt?**     | **Tausende Geräte** – von Lampen bis zu Sensoren.                                               |
| **Kann ich Home Assistant ohne Cloud nutzen?** | Ja! Home Assistant läuft **komplett lokal**.                                                   |
| **Kann ich eigene Skripte schreiben?**     | Ja! Mit **YAML** und **Python** lassen sich **komplexe Automationen** erstellen.              |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Home Assistant installieren](link-zu-home-assistant-installation)**: Home Assistant auf dem Raspberry Pi einrichten.
- **[Geräte integrieren](link-zu-home-assistant-geraete)**: Lampen, Sensoren und mehr anbinden.
- **[Automatisierungen erstellen](link-zu-home-assistant-automatisierung)**: Intelligente Regeln und Skripte erstellen.
- **[Home Assistant und IoT](link-zu-home-assistant-iot)**: Eigene IoT-Projekte integrieren.

---

**💡 Warum Home Assistant mit DOITPi?**

- **Einfachheit**: **Intuitive Steuerung** – ideal für Einsteiger:innen.
- **Flexibilität**: **Offen und erweiterbar** – perfekt für Experimente.
- **Praktisch**: **Lokal und sicher** – volle Kontrolle über dein Smart Home!

# Low-Code & Bildungstools – Einfacher Einstieg in IoT und Programmierung

**Low-Code-Tools** machen **Programmierung und IoT** zugänglich – **ohne komplexen Code**.

💡 **Warum Low-Code in der Bildung?**

- **Einfacher Einstieg**: **Visuelle Programmierung** für schnelle Erfolge.
- **Praktisches Lernen**: **Theorie greifbar machen** – ideal für DOITPi.
- **Motivation**: **Experimentieren ohne Syntaxstress**.

---

## 🔧 **Node-RED – Visuelle Programmierung für IoT**

**Node-RED** ist ein **grafischer Editor** für IoT-Abläufe:

| **Feature**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Drag & Drop**           | **Nodes** (z. B. Sensoren, MQTT, Dashboards) per Mausklick verbinden.                          |
| **Kein Code nötig**       | **JavaScript/Node.js** läuft im Hintergrund – du musst nichts programmieren.                   |
| **Echtzeit-Vorschau**     | **Flows** sofort testen und anpassen.                                                            |

💡 **Beispiel**:

- **Sensorwerte** vom Raspberry Pi einlesen.
- **Dashboards** erstellen oder **Telegram-Bots** steuern.

---

## 🧩 **Blockly & Scratch – Programmieren lernen mit Bausteinen**

**Blockly** (Google) und **Scratch** (MIT) machen **Programmieren kinderleicht**:

| **Tool**               | **Beschreibung**                                                                                     |
|------------------------|-------------------------------------------------------------------------------------------------|
| **Blockly**           | **Grafische Blöcke** für Befehle, Schleifen und Bedingungen.                                  |
| **Scratch**            | **Visuelle Programmierung** – ideal für Einsteiger:innen.                                      |

💡 **Beispiel**:

```plaintext
Wenn [Taste A gedrückt] → Bewege Figur [10 Schritte]
```

💡 **Mit DOITPi**:

- **LEDs steuern** oder **Servos** am Raspberry Pi ansteuern.
- **Theorie greifbar machen** – perfekt für Schulen.

---

## 📊 **Heimdall – Dashboard für Ordnung im Projekt-Dschungel**

**Heimdall** ist ein **zentrales Start-Dashboard** für alle Tools:

| **Feature**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Übersichtliche Kacheln** | **Apps und Dienste** (Node-RED, Grafana, Portainer) zentral verwalten.                         |
| **Gruppierung**          | **Projekte und Teams** organisieren.                                                              |
| **Einfacher Zugriff**     | **Keine URLs merken** – alles auf einen Blick.                                                 |

💡 **Beispiel**:

- **Schul-Labore**: Schüler:innen starten direkt vom Dashboard.
- **Projektmanagement**: **Alle Tools** an einem Ort.

---

## 🎓 **Der pädagogische Mehrwert von Low-Code-Tools**

Low-Code-Tools passen **perfekt zu DOITPi**:

| **Vorteil**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Einstiegshürden senken** | **Kein Syntaxstress** – Fokus auf Logik und Kreativität.                                        |
| **Verständnis fördern**   | **Visuelle Abläufe** vor der echten Programmierung.                                          |
| **Experimentieren**      | **Schnelle Erfolge** motivieren zum Weiterlernen.                                             |

💡 **Anwendungsfälle**:

- **IoT-Projekte**: **Node-RED** für Sensoren und Aktoren.
- **Programmieren lernen**: **Blockly/Scratch** für Grundlagen.
- **Projektmanagement**: **Heimdall** für Übersicht.

---

## 🚀 **Low-Code-Tools in der Praxis mit DOITPi**

### **1. Node-RED installieren**

```bash
# Node-RED auf dem Raspberry Pi installieren
sudo apt install nodered
```

### **2. Scratch für Raspberry Pi nutzen**

💡 **Tipp**:

- **Scratch 3** mit **GPIO-Erweiterung** für Hardware-Steuerung.

### **3. Heimdall einrichten**

```bash
# Heimdall mit Docker starten
docker run -d --name=heimdall -p 80:80 -p 443:443 lscr.io/linuxserver/heimdall:latest
```

---

## ❓ **Häufige Fragen zu Low-Code-Tools**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Kann ich Node-RED auf dem Raspberry Pi nutzen?** | Ja! Node-RED läuft **stabil** auf dem Raspberry Pi.                                           |
| **Kann ich Scratch für IoT-Projekte nutzen?** | Ja! Mit **GPIO-Erweiterungen** für Hardware-Steuerung.                                         |
| **Was ist der Vorteil von Heimdall?**      | **Zentrale Übersicht** für alle Tools – ideal für Schulen.                                     |
| **Kann ich Low-Code-Tools mit DOITPi kombinieren?** | Ja! **Perfekte Ergänzung** für visuelles Lernen und IoT-Projekte.                              |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Node-RED einrichten](link-zu-nodered)**: Visuelle IoT-Programmierung starten.
- **[Scratch für IoT](link-zu-scratch-iot)**: Hardware mit Scratch steuern.
- **[Heimdall nutzen](link-zu-heimdall)**: Projekt-Dashboard einrichten.
- **[Low-Code in der Bildung](link-zu-lowcode-bildung)**: Visuelle Tools im Unterricht einsetzen.

---

**💡 Warum Low-Code-Tools mit DOITPi?**

- **Einfachheit**: **Visuelle Programmierung** – ideal für Einsteiger:innen.
- **Flexibilität**: **Kombinierbar** mit echten IoT-Projekten.
- **Praktisch**: **Schnelle Erfolge** – perfekt für Bildung und Experimente!

# CustomPiOS – Eigene Raspberry-Pi-Distributionen leicht gebaut

**CustomPiOS** ist ein **mächtiges Open-Source-Tool**, das den **automatisierten Bau eigener Linux-Distributionen** für den **Raspberry Pi** vereinfacht.

💡 **Warum CustomPiOS?**

- **Reproduzierbare Images**: Kein manuelles Aufsetzen von SD-Karten.
- **Automatisierung**: Software, Konfigurationen und Skripte werden **automatisch integriert**.
- **Flexibilität**: Ideal für **Bildung, IoT-Projekte oder DevOps**.

---

## 🔧 **Was ist CustomPiOS?**

CustomPiOS **vereinfacht den Bauprozess** eigener Linux-Derivate für **ARM-Plattformen** (z. B. Raspberry Pi):

| **Feature**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Image-Anpassung**       | Bestehende Images (z. B. Raspberry Pi OS) werden **modifiziert**.                            |
| **Software-Integration**  | Pakete, Konfigurationen und Skripte werden **automatisch hinzugefügt**.                       |
| **Docker-basiert**         | Der Build-Prozess läuft in einem **Docker-Container** – plattformunabhängig.                  |

💡 **Vorteile**:

- **Zeitersparnis**: Kein manuelles Installieren von Paketen.
- **Reproduzierbarkeit**: Images lassen sich **jederzeit neu erstellen**.
- **Skalierbarkeit**: Ideal für **Klassen, Makerspaces oder Projekte**.

---

## 🚀 **Installation und Arbeitsweise**

CustomPiOS nutzt **Docker** für den Build-Prozess:

### **1. Repository klonen**

```bash
git clone https://github.com/guysoft/CustomPiOS.git
cd CustomPiOS
```

### **2. Build-Prozess starten**

```bash
cd meinprojekt/src
docker run -v `pwd`:/distro --name mydistro_builder --device /dev/loop-control guysoft/custompios:devel
```

💡 **Tipp**:

- **Docker Compose** für komfortablere Nutzung:

  ```bash
  docker-compose up
  ```

- **Workspace-Ordnern**: Jede Variante (z. B. mit unterschiedlichen Serverdiensten) wird **getrennt verwaltet**.

---

## 🎓 **Typische Anwendungsfälle**

CustomPiOS ist **ideal für Bildung, IoT und DevOps**:

| **Anwendung**               | **Beispiel**                                                                                     |
|-----------------------------|-------------------------------------------------------------------------------------------------|
| **Schulklassen**            | Vorbereitetes Image mit **Python, Lernprogrammen und Netzwerkeinbindung**.                     |
| **Heimautomation**          | Image mit **MQTT-Broker, Home Assistant und Node-RED**.                                         |
| **DevOps-Projekte**         | Automatisierte Bereitstellung von **vorkonfigurierten Images**.                              |

💬 **Beispiel**:

- **Schulklasse**: Ein Image für alle Schüler:innen – **vorkonfiguriert und bereit zum Flashen**.
- **Heimautomation**: Image mit **MQTT, Home Assistant und Node-RED** – einfach flashen und starten.

---

## ❓ **Häufige Fragen zu CustomPiOS**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Kann ich CustomPiOS auf Windows nutzen?** | Ja! Dank **Docker** läuft CustomPiOS auf **Linux, macOS und Windows**.                          |
| **Wie lange dauert ein Build?**           | Abhängig von der Hardware – meist **10–30 Minuten**.                                           |
| **Kann ich mehrere Images verwalten?**     | Ja! Jede Variante wird in **eigenen Workspace-Ordnern** verwaltet.                            |
| **Kann ich CustomPiOS für den Raspberry Pi 5 nutzen?** | Ja! CustomPiOS unterstützt **alle Raspberry-Pi-Modelle**.                                       |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[CustomPiOS installieren](link-zu-custompios-installation)**: CustomPiOS auf deinem System einrichten.
- **[Images anpassen](link-zu-custompios-images)**: Software und Konfigurationen integrieren.
- **[CustomPiOS und Docker](link-zu-custompios-docker)**: Build-Prozess mit Docker optimieren.
- **[CustomPiOS für Bildung](link-zu-custompios-bildung)**: Images für Schulklassen erstellen.

---

**💡 Warum CustomPiOS mit DOITPi?**

- **Effizienz**: Images werden **automatisiert und reproduzierbar** erstellt.
- **Flexibilität**: Von **Bildung** bis **IoT** – CustomPiOS passt sich an.
- **Praktisch**: Ideal für **Klassen, Makerspaces und DevOps-Projekte**!

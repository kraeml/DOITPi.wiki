# IoTStack – Docker-basierte IoT-Plattform für Raspberry Pi

**IoTStack** ist ein **Open-Source-Projekt**, das als **Baukasten für Docker-Compose** dient – speziell für **IoT-Anwendungen** auf dem **Raspberry Pi**.

💡 **Was ist IoTStack?**

- **Docker-basiert**: Nutzt **Docker-Container** für einfache Verwaltung.
- **Vorgefertigte Dienste**: Enthält **Node-RED, Grafana, InfluxDB, Mosquitto (MQTT), Portainer, Adminer** und mehr.
- **Sofort einsatzbereit**: Keine komplexen Installationen – **einfach starten und loslegen**.

---

## 🧩 **Wie funktioniert IoTStack?**

IoTStack ist ein **„Ready-to-use“-Werkzeugkasten** für den Raspberry Pi:

| **Komponente**       | **Beschreibung**                                                                                     |
|----------------------|-------------------------------------------------------------------------------------------------|
| **Docker**           | **Container-Technologie** für einfache, ressourcenschonende Bereitstellung.                 |
| **Node-RED**         | **Grafische Steuerung** für IoT-Logik.                                                          |
| **Grafana**          | **Visualisierung** von Sensordaten.                                                              |
| **InfluxDB**         | **Zeitreihendatenbank** für Messwerte.                                                          |
| **Mosquitto (MQTT)**  | **Kommunikationsprotokoll** für IoT-Geräte.                                                     |
| **Portainer**        | **Docker-Verwaltung** per Weboberfläche.                                                         |

💡 **Vorteile**:

- **Einfach**: Keine manuelle Installation – **fertige Container**.
- **Flexibel**: **Erweiterbar** mit eigenen Docker-Images.
- **Praktisch**: Ideal für **Schulen, Makerspaces und Entwickler:innen**.

---

## 🎓 **Warum IoTStack für DOITPi?**

IoTStack ist **perfekt für DOITPi**:

| **Zielgruppe**            | **Nutzen**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Schulen & Hochschulen** | **Praktische IoT-Erfahrung** – ohne lange Einrichtung.                                       |
| **Makerspaces**           | **Schnelle IoT-Prototypen** mit Docker.                                                        |
| **Entwickler:innen**      | **Experimentieren** mit IoT-Stacks und DevOps-Tools.                                          |

💡 **Anwendungsfälle**:

- **IoT-Projekte**: Sensoren, Aktoren und Datenbanken **sofort nutzen**.
- **Datenvisualisierung**: **Grafana-Dashboards** für Echtzeitdaten.
- **Automatisierung**: **Node-RED** für logische Steuerungen.

---

## 🚀 **IoTStack in der Praxis mit DOITPi**

### **1. IoTStack installieren**

```bash
# IoTStack-Repository klonen
git clone https://github.com/gcgarner/IOTstack.git
cd IOTstack
```

### **2. Docker-Container starten**

```bash
# Docker-Compose starten
docker-compose up -d
```

### **3. Dienste nutzen**

💡 **Beispiel**:

- **Grafana**: `http://<IP-Adresse-des-Raspberry-Pi>:3000`
- **Node-RED**: `http://<IP-Adresse-des-Raspberry-Pi>:1880`
- **Portainer**: `http://<IP-Adresse-des-Raspberry-Pi>:9000`

---

## ❓ **Häufige Fragen zu IoTStack**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Kann ich IoTStack auf dem Raspberry Pi nutzen?** | Ja! IoTStack ist **optimiert** für den Raspberry Pi.                                          |
| **Welche Dienste sind enthalten?**        | **Node-RED, Grafana, InfluxDB, Mosquitto, Portainer, Adminer** und mehr.                        |
| **Kann ich eigene Container hinzufügen?** | Ja! IoTStack ist **erweiterbar** mit eigenen Docker-Images.                                    |
| **Kann ich IoTStack für Bildung nutzen?**  | Ja! Ideal für **Schulen, Hochschulen und Workshops**.                                         |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[IoTStack installieren](link-zu-iotstack-installation)**: IoTStack auf dem Raspberry Pi einrichten.
- **[Docker und IoTStack](link-zu-docker-iotstack)**: Docker-Container für IoT nutzen.
- **[Node-RED mit IoTStack](link-zu-nodered-iotstack)**: Grafische IoT-Steuerung einrichten.
- **[Grafana mit IoTStack](link-zu-grafana-iotstack)**: Sensordaten visualisieren.

---

**💡 Warum IoTStack mit DOITPi?**

- **Einfachheit**: **Sofort einsatzbereit** – keine komplexe Einrichtung.
- **Flexibilität**: **Vorgefertigte Dienste** für IoT und DevOps.
- **Praktisch**: **Ideal für Bildung, Makerspaces und Entwickler:innen**!

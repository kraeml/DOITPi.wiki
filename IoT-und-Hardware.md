# IoT und Hardware – Grundlagen für Raspberry Pi und DOITPi

**IoT** (*Internet der Dinge*) verbindet **physische Geräte** (Sensoren, Aktoren, Mikrocontroller) über das **Internet** – für **Datenerfassung, Steuerung und Automatisierung**.

💡 **Was ist IoT?**

- **Vernetzte Geräte**: Sensoren, Aktoren und Mikrocontroller **tauschen Daten aus**.
- **Anwendungsfälle**: **Smart Home, Industrieautomation, Echtzeit-Überwachung**.

---

## 🔌 **Sensoren und Aktoren**

Sensoren und Aktoren sind die **Grundbausteine** des IoT:

| **Komponente**       | **Funktion**                                                                                     |
|----------------------|-------------------------------------------------------------------------------------------------|
| **Sensoren**         | Messen **Umweltparameter** (z. B. Temperatur, Luftfeuchtigkeit).                              |
| **Aktoren**          | Führen **Aktionen aus** (z. B. Motoren, Relais).                                                |

💡 **Steuerung mit Raspberry Pi**:

- **GPIO** (*General Purpose Input/Output*): Digitale Ein- und Ausgänge für **einfache Steuerung**.
- **I²C-Bus**: **Mehrere Sensoren** über **zwei Leitungen** (SDA, SCL) anschließen.

---

## 📡 **MQTT – Kommunikation für IoT**

**MQTT** (*Message Queuing Telemetry Transport*) ist ein **leichtgewichtiges Protokoll** für IoT:

| **Feature**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Publish-Subscribe**     | Geräte senden (**Publisher**) oder empfangen (**Subscriber**) Daten.                          |
| **Zuverlässig**           | Funktioniert auch bei **instabilen Netzwerken**.                                              |
| **Ressourcenschonend**    | Ideal für **kleine Geräte** mit begrenzter Leistung.                                          |

💡 **Beispiel**:

```bash
# MQTT-Nachricht veröffentlichen
mosquitto_pub -h test.mosquitto.org -t "sensor/temperature" -m "23.5"
```

---

## 🔧 **PlatformIO und ESPHome**

**PlatformIO** und **ESPHome** sind **Tools für IoT-Entwicklung**:

| **Tool**               | **Beschreibung**                                                                                     |
|------------------------|-------------------------------------------------------------------------------------------------|
| **PlatformIO**         | **Entwicklungsumgebung** für Mikrocontroller (z. B. ESP32, ESP8266).                          |
| **ESPHome**            | **Firmware-Plattform** für ESP-Chips – **einfache Konfiguration** mit YAML.                   |

💡 **Beispiel (ESPHome)**:

```yaml
# ESPHome-Konfiguration für einen Sensor
sensor:
  - platform: dht
    pin: GPIO4
    temperature:
      name: "Temperatur"
    humidity:
      name: "Luftfeuchtigkeit"
```

---

## 🎓 **Warum IoT und Hardware für DOITPi?**

**DOITPi** macht IoT **einfach und praxisnah**:

| **Vorteil**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Sofort einsatzbereit**  | **Automatisierte Plattform** für DevOps und IoT.                                                |
| **Bildungsfreundlich**    | **Einfacher Einstieg** in Linux, IoT-Hardware und moderne Tools.                                |
| **Flexibel**             | **Sensoren, Aktoren und Protokolle** kombinieren – ideal für Experimente.                      |

💡 **Anwendungsfälle**:

- **Smart Home**: Lampen, Thermostate und Sensoren steuern.
- **Industrieautomation**: Maschinen überwachen und steuern.
- **Umweltmonitoring**: Temperatur, Luftqualität und mehr messen.

---

## 🚀 **IoT und Hardware in der Praxis mit DOITPi**

### **1. MQTT-Broker einrichten**

```bash
# Mosquitto MQTT-Broker installieren
sudo apt install mosquitto mosquitto-clients
```

### **2. Sensoren mit I²C anschließen**

💡 **Beispiel**:

- **BME280** (Temperatur, Luftfeuchtigkeit) an **I²C-Bus** anschließen.
- **Adresse prüfen**:

  ```bash
  sudo i2cdetect -y 1
  ```

### **3. PlatformIO-Projekt erstellen**

```bash
# PlatformIO installieren
pip install platformio
```

---

## ❓ **Häufige Fragen zu IoT und Hardware**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Was ist der Unterschied zwischen Sensoren und Aktoren?** | **Sensoren messen**, **Aktoren handeln**.                                                      |
| **Kann ich MQTT auf dem Raspberry Pi nutzen?** | Ja! Mit **Mosquitto** oder anderen Brokern.                                                    |
| **Welche Mikrocontroller eignen sich für IoT?** | **ESP32, ESP8266, Arduino** – ideal für IoT-Projekte.                                          |
| **Kann ich DOITPi für IoT-Projekte nutzen?** | Ja! DOITPi bietet eine **automatisierte Plattform** für IoT und DevOps.                         |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[IoT-Grundlagen](link-zu-iot-grundlagen)**: IoT-Konzepte verstehen.
- **[MQTT mit DOITPi](link-zu-mqtt)**: MQTT-Broker einrichten und nutzen.
- **[PlatformIO und ESPHome](link-zu-platformio-esphome)**: Mikrocontroller programmieren.
- **[IoT-Projekte mit DOITPi](link-zu-iot-projekte)**: Sensoren und Aktoren ansteuern.

---

**💡 Warum IoT und Hardware mit DOITPi?**

- **Einfachheit**: **Schneller Einstieg** in IoT und Hardware.
- **Flexibilität**: **Viele Protokolle und Geräte** kombinierbar.
- **Praktisch**: **Automatisierte Plattform** für Bildung und Entwicklung!

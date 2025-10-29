# I²C – Kommunikation für Mikrocontroller und Raspberry Pi

**I²C** (*Inter-Integrated Circuit*, ausgesprochen *I-Quadrat-C*) ist ein **einfaches Kommunikationsprotokoll** für Mikrocontroller wie **Raspberry Pi** oder **Arduino**.

💡 **Was ist I²C?**

- **Zwei-Leiter-Bus**: Kommuniziert über **SDA** (Daten) und **SCL** (Takt).
- **Master-Slave-Prinzip**: Ein **Master** (z. B. Raspberry Pi) steuert mehrere **Slaves** (Sensoren, Displays).
- **Adressierung**: Bis zu **127 Geräte** pro Bus – jedes mit einer **eindeutigen Adresse**.

---

## 🔌 **Wie funktioniert I²C?**

I²C ist **einfach und effizient**:

| **Komponente**       | **Beschreibung**                                                                                     |
|----------------------|-------------------------------------------------------------------------------------------------|
| **SDA (Serial Data)** | **Datenleitung** – überträgt die Informationen.                                               |
| **SCL (Serial Clock)** | **Taktleitung** – synchronisiert die Kommunikation.                                           |
| **Adressen**         | Jedes Gerät hat eine **eindeutige Adresse** (z. B. `0x76` für BME280).                         |

💡 **Beispiel**:

- **Temperatursensor (BME280)** und **OLED-Display** am selben Bus.
- **Linux-Tools** wie `i2cdetect` zeigen angeschlossene Geräte:

  ```bash
  sudo i2cdetect -y 1
  ```

---

## 🎓 **Warum I²C für DOITPi?**

I²C ist **ideal für DOITPi-Projekte**:

| **Vorteil**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Minimale Verkabelung**  | Nur **2 Signalleitungen** (+ Stromversorgung) nötig.                                           |
| **Gute Unterstützung**    | Funktioniert mit **Linux, Python, C++** und mehr.                                               |
| **IoT-freundlich**        | **Stromsparend** und perfekt für **kleine Embedded-Projekte**.                                  |

💡 **Anwendungsfälle**:

- **Umweltdaten erfassen** (z. B. Temperatur, Luftfeuchtigkeit).
- **Displays ansteuern** (z. B. OLED, LCD).
- **Motoren und Aktoren steuern**.

---

## 🚀 **I²C in der Praxis mit DOITPi**

### **1. I²C aktivieren**

```bash
# I²C im Raspberry Pi aktivieren
sudo raspi-config
```

💡 **Tipp**: Wähle **Interfacing Options → I2C → Enable**.

### **2. Geräte anschließen**

- **SDA** an **GPIO 2 (Pin 3)**
- **SCL** an **GPIO 3 (Pin 5)**
- **Stromversorgung** (3.3V oder 5V)

### **3. Geräte erkennen**

```bash
# Angeschlossene I²C-Geräte anzeigen
sudo i2cdetect -y 1
```

---

## ❓ **Häufige Fragen zu I²C**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Kann ich I²C auf dem Raspberry Pi nutzen?** | Ja! I²C ist **standardmäßig unterstützt**.                                                     |
| **Wie viele Geräte kann ich anschließen?** | Bis zu **127 Geräte** pro Bus.                                                               |
| **Kann ich I²C mit Python nutzen?**        | Ja! Mit der Bibliothek **smbus2**.                                                             |
| **Was mache ich bei Adresskonflikten?**   | **Adressen prüfen** und ggf. **Geräte umkonfigurieren**.                                       |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[I²C aktivieren](link-zu-i2c-aktivieren)**: I²C auf dem Raspberry Pi einrichten.
- **[I²C und Sensoren](link-zu-i2c-sensoren)**: Temperatursensoren und mehr anbinden.
- **[I²C und Displays](link-zu-i2c-displays)**: OLED- und LCD-Displays ansteuern.
- **[I²C und Python](link-zu-i2c-python)**: I²C-Geräte mit Python programmieren.

---

**💡 Warum I²C mit DOITPi?**

- **Einfachheit**: **Minimale Verkabelung** – ideal für Einsteiger:innen.
- **Flexibilität**: **Viele Geräte** an einem Bus – perfekt für IoT.
- **Praktisch**: **Automatisierbar** mit Skripten und DevOps-Tools!

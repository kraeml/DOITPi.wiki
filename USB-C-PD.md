# USB-C PD & USV für den Raspberry Pi

**USB-C PD** (*Power Delivery*) und **USV** (*Unterbrechungsfreie Stromversorgung*) sind entscheidend für eine **stabile Stromversorgung** des Raspberry Pi – besonders für **Bildung, Entwickler:innen und IoT-Projekte**.

💡 **Warum USB-C PD?**

- **Flexible Stromversorgung**: USB-C PD ermöglicht **variable Spannung und Stromstärke** (5 V bis 20 V).
- **Stabiler Betrieb**: Ideal für **Raspberry Pi 4/5** und Zubehör.
- **Kompatibilität**: Offizielle **Raspberry Pi USB-C PD-Netzteile** sind zu empfehlen.

---

## ⚡ **USB-C PD für Raspberry Pi**

USB-C PD sorgt für eine **optimale Stromversorgung**:

| **Modell**               | **Empfohlene Leistung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------------------|
| **Raspberry Pi 4/5**      | **Mindestens 12,5–15 W** (5 V bei 3 A bis 5 A).                                                             |
| **Offizielles Netzteil**  | Bis zu **45 W** (variable Spannung: 5 V–20 V).                                                              |

💡 **Wichtig**:

- **Kabelkompatibilität**: Manche "intelligente" USB-C-Kabel können Probleme verursachen.
- **Platinenrevision**: Raspberry Pi 4 hatte eine **Aktualisierung für USB-C-Konnektivität**.

---

## 🔋 **USV für unterbrechungsfreien Betrieb**

Eine **USV** schützt vor **Stromausfällen** und **Datenverlust**:

| **Funktion**               | **Beschreibung**                                                                                     |
|-----------------------------|-------------------------------------------------------------------------------------------------|
| **Automatische Umschaltung** | Bei Stromausfall schaltet die USV auf **Batteriebetrieb** um.                                |
| **Sauberer Shutdown**       | Verhindert **Datenverlust** durch plötzliche Stromunterbrechungen.                          |
| **Intelligente Module**     | Spezielle USV-Module für den Raspberry Pi erkennen Stromausfälle und **initiieren einen sicheren Shutdown**. |

💬 **Empfehlungen für USV-Lösungen**:

- **Spezialisierte USV-Module** für den Raspberry Pi.
- **Powerbanks mit USB-C PD** für mobilen Einsatz.

---

## 🎓 **USB-C PD & USV mit DOITPi**

Für **DOITPi-Nutzer:innen** (Bildung, Entwickler:innen, Lernende) ist ein **gutes USB-C PD-Netzteil** und eine **USV** das **ideale Setup**:

| **Vorteil**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Stabiler Strom**        | USB-C PD sorgt für **variable und stabile Stromversorgung**.                                    |
| **Unterbrechungsfreier Betrieb** | USV schützt vor **Stromausfällen** und **Datenverlust**.                                      |
| **Mobilität**              | Powerbanks mit USB-C PD ermöglichen **netzunabhängiges Arbeiten**.                             |

💡 **Tipp für DOITPi-Projekte**:

- **Offizielle Raspberry Pi USB-C PD-Netzteile** nutzen.
- **USV-Module** in Projekte integrieren, um **Datenverlust zu vermeiden**.

---

## 🚀 **Praktische Tipps für USB-C PD & USV**

### **1. USB-C PD-Netzteil auswählen**

- **Empfohlen**: Offizielles **Raspberry Pi USB-C PD-Netzteil** (bis zu 45 W).
- **Alternativ**: Hochwertige **Drittanbieter-Netzteile** mit USB-C PD.

### **2. USV-Lösung einrichten**

- **USV-Module für Raspberry Pi** nutzen (z. B. mit **UPS HAT**).
- **Powerbanks mit USB-C PD** für unterwegs.

💬 **Beispiel für USV-Modul**:

```bash
# Beispiel: USV-Modul mit Python-Skript überwachen
import time
import subprocess

while True:
    voltage = subprocess.check_output(["vcgencmd", "measure_volts", "core"]).decode().strip()
    print(f"Aktuelle Spannung: {voltage}")
    time.sleep(5)
```

---

## ❓ **Häufige Fragen zu USB-C PD & USV**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Welches Netzteil ist für den Raspberry Pi 5 geeignet?** | **Offizielles USB-C PD-Netzteil** (45 W) oder **Drittanbieter-Netzteile** mit 15 W+.          |
| **Kann ich eine Powerbank mit USB-C PD nutzen?** | Ja! Ideal für **mobilen Einsatz**.                                                            |
| **Wie richte ich eine USV für den Raspberry Pi ein?** | Nutze **USV-Module** (z. B. UPS HAT) oder **Powerbanks mit USB-C PD**.                        |
| **Was tun bei Stromausfall?**              | Eine USV schaltet auf **Batteriebetrieb** um und ermöglicht einen **sauberen Shutdown**.    |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[USB-C PD-Netzteile](link-zu-usb-c-pd-netzteile)**: Empfohlene Netzteile für Raspberry Pi.
- **[USV-Module für Raspberry Pi](link-zu-usv-module)**: Unterbrechungsfreie Stromversorgung einrichten.
- **[Mobil mit Powerbanks](link-zu-powerbanks)**: USB-C PD-Powerbanks für unterwegs nutzen.

---

**💡 Warum USB-C PD & USV mit DOITPi?**

- **Stabilität**: USB-C PD sorgt für **zuverlässige Stromversorgung**.
- **Sicherheit**: USV schützt vor **Stromausfällen** und **Datenverlust**.
- **Flexibilität**: Ideal für **Bildung, Makerspaces und DevOps/IoT-Projekte**!

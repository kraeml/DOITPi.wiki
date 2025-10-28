H# Programmierung & Skripting

Mit einem **Raspberry Pi** kannst du **viele Aufgaben automatisieren** – vom Systemstart bis zur Sensorsteuerung. **Programmierung & Skripting** hilft dir dabei, **Arbeit zu sparen** und Abläufe **reproduzierbar** zu gestalten.

---

## 🔧 **Bash-Skripting: Automatisierung mit Bash**

Die **Bash** ist die **Standard-Shell** unter Linux und dein **täglicher Begleiter** auf dem Raspberry Pi.

💡 **Wofür Bash-Skripting?**

- **Wiederkehrende Aufgaben automatisieren** (z. B. Backups, Logdateien auswerten, Services starten).
- **Einfache Befehle kombinieren** (z. B. `ls`, `cp`, `grep`) zu einer **logischen Abfolge**.
- **Prozesse dokumentieren** und **Fehlerquellen minimieren**.

💬 **Beispiel-Skript**:

```bash
#!/bin/bash
# Backup aller Python-Skripte im Home-Verzeichnis
tar -czvf python_backup_$(date +%Y-%m-%d).tar.gz ~/python_scripts/
echo "Backup erstellt: python_backup_$(date +%Y-%m-%d).tar.gz"
```

---

## 🐍 **Python für IoT/DevOps: Warum Python so beliebt ist**

Python ist auf dem Raspberry Pi **vorinstalliert** und gilt als **universelle Sprache** für IoT und DevOps.

| **Vorteil**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Einfach zu lernen**     | Klare Syntax, leicht lesbar.                                                                     |
| **Vielseitig**            | Von Hardware-Steuerung bis Cloud-Automatisierung.                                               |
| **Riesige Bibliotheksauswahl** | Bibliotheken für fast jeden Anwendungsfall.                                                   |

💡 **Typische Bibliotheken für IoT/DevOps**:

| **Bibliothek**       | **Zweck**                                                                                     |
|-----------------------|-----------------------------------------------------------------------------------------------|
| `gpiozero`, `RPi.GPIO` | **Hardwaresteuerung** (Sensoren, LEDs, Motoren).                                               |
| `requests`           | **Web-APIs und IoT-Kommunikation**.                                                          |
| `pandas`, `numpy`     | **Datenanalyse**.                                                                             |
| `paramiko`, `fabric`  | **DevOps-Automatisierung über SSH**.                                                          |

💬 **Beispiel**:

```python
from gpiozero import LED
from time import sleep

led = LED(17)
while True:
    led.on()
    sleep(1)
    led.off()
    sleep(1)
```

---

## 📜 **YAML: Konfigurationen, so lesbar wie Klartext**

**YAML** (*YAML Ain’t Markup Language*) ist ein **einfaches, aber mächtiges Format** für Konfigurationen.

💡 **Vorteile von YAML**:

- **Lesbar**: Keine komplizierten XML-Strukturen, sondern **Einrückungen und Klartext**.
- **Flexibel**: Wird in **Docker, Ansible, GitHub Actions** und vielen anderen Tools genutzt.

💬 **Beispiel in DOITPi**:

```yaml
# Docker Compose-Beispiel
version: '3.8'
services:
  web:
    image: nginx
    ports:
      - "80:80"
  db:
    image: postgres
    environment:
      POSTGRES_PASSWORD: example
```

---

## 🧪 **JupyterLab: Interaktive Programmierung mit Python**

**JupyterLab** ist ein **webbasiertes Entwicklungswerkzeug**, das sich perfekt für **Unterricht, Forschung und Prototyping** eignet.

💡 **Vorteile von JupyterLab**:

- **Interaktiv**: Führe Code-Zellen direkt aus und sehe Ergebnisse sofort.
- **Dokumentation**: Kombiniere **Code, Erklärtexte und Diagramme** in einem Notebook.
- **Ideal für Bildung**: Schritt-für-Schritt-Erklärungen und Live-Darstellung von Ergebnissen.

💬 **Typische Einsatzszenarien**:

- **Datenanalyse und Visualisierung**
- **Dokumentation von IoT-Messreihen**
- **Schritt-für-Schritt-Erklärungen im Unterricht**

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Bash-Skripting vertiefen](link-zu-bash)**: Automatisierung mit Shell-Skripten.
- **[Python für IoT](link-zu-python-iot)**: Sensoren und Aktoren steuern.
- **[YAML in DOITPi](link-zu-yaml)**: Konfigurationen für Docker und Ansible.
- **[JupyterLab nutzen](link-zu-jupyterlab)**: Interaktive Python-Notebooks erstellen.

---

**💡 Warum Programmierung & Skripting mit DOITPi?**

- **Praktisch lernen**: Automatisierung **hands-on** auf dem Raspberry Pi.
- **Flexibel**: Von einfachen Skripten bis zu komplexen IoT/DevOps-Projekten.
- **Zukunftssicher**: Programmierung ist ein **Kernskill** in der modernen IT!

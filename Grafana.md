# Grafana – Datenvisualisierung für IoT und DevOps

**Grafana** ist eine **freie Open-Source-Software** zur **Visualisierung von Mess- und Betriebsdaten**.

💡 **Was ist Grafana?**

- **Interaktive Dashboards**: Verwandelt **Daten in ansprechende, interaktive Grafiken**.
- **Datenquellen**: Verbindet sich mit **Prometheus, InfluxDB, MySQL** und mehr.
- **Webbasiert**: Konfiguration und Nutzung **direkt im Browser**.

---

## 📊 **Wie funktioniert Grafana?**

Grafana **visualisiert Daten** – ohne sie selbst zu speichern:

| **Feature**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Datenquellen**          | Liest Daten aus **Prometheus, InfluxDB, MySQL** und anderen Quellen.                          |
| **Dashboards**            | Erstellt **interaktive Grafiken** (z. B. CPU-Last, Sensordaten).                            |
| **Alarme**                | **Automatische Warnungen** bei kritischen Werten.                                              |

💡 **Beispiel**:

- **CPU-Last** eines Raspberry Pi-Clusters.
- **Temperaturdaten** von IoT-Sensoren.
- **Netzwerklatenz** in Echtzeit.

---

## 🎓 **Warum Grafana für DOITPi?**

Grafana ist **ideal für DOITPi-Projekte**:

| **Zielgruppe**            | **Nutzen**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Schulen & Hochschulen** | **Live-Daten** aus IoT-Experimenten oder Linux-Systemen visualisieren.                         |
| **Entwickler:innen**      | **Stabilität von Microservices oder Raspberry-Pi-Clustern** überwachen.                      |
| **Lernende**              | **Unmittelbares Feedback** aus Projekten – z. B. Temperaturwerte als Kurve.                  |

💡 **Vorteile**:

- **Anschaulich**: Daten werden **verständlich und interaktiv** dargestellt.
- **Flexibel**: Hunderte **Plug-ins** für zusätzliche Funktionen.
- **Praktisch**: Ideal für **Unterricht, Makerspaces und IoT-Projekte**.

---

## 🚀 **Grafana in der Praxis mit DOITPi**

### **1. Grafana installieren**

```bash
sudo apt install grafana
```

### **2. Grafana starten**

```bash
sudo systemctl start grafana-server
```

### **3. Im Browser öffnen**

💡 **Tipp**:

- Öffne `http://<IP-Adresse-des-Raspberry-Pi>:3000` im Browser.
- Standard-Benutzername/Passwort: `admin`/`admin`.

---

## ❓ **Häufige Fragen zu Grafana**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Kann ich Grafana auf dem Raspberry Pi nutzen?** | Ja! Grafana läuft **stabil** auf dem Raspberry Pi.                                             |
| **Welche Datenquellen unterstützt Grafana?** | **Prometheus, InfluxDB, MySQL, PostgreSQL** und viele mehr.                                    |
| **Kann ich eigene Dashboards erstellen?**  | Ja! Dashboards lassen sich **individuell konfigurieren**.                                       |
| **Kann ich Alarme einrichten?**           | Ja! Grafana unterstützt **automatische Warnungen**.                                           |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Grafana installieren](link-zu-grafana-installation)**: Grafana auf dem Raspberry Pi einrichten.
- **[Grafana und IoT](link-zu-grafana-iot)**: Sensordaten visualisieren.
- **[Grafana und Prometheus](link-zu-grafana-prometheus)**: Systemdaten überwachen.
- **[Grafana-Plug-ins](link-zu-grafana-plugins)**: Zusätzliche Funktionen nutzen.

---

**💡 Warum Grafana mit DOITPi?**

- **Anschaulich**: Daten werden **verständlich und interaktiv** dargestellt.
- **Flexibel**: Hunderte **Plug-ins** für zusätzliche Funktionen.
- **Praktisch**: Ideal für **Unterricht, Makerspaces und IoT-Projekte**!

# Prometheus – Open-Source-Monitoring für DOITPi

**Prometheus** ist ein **Open-Source-Monitoring-System** für **Metriken und Zustände** moderner IT-Systeme.

💡 **Was ist Prometheus?**

- **Cloud Native**: Entwickelt von **SoundCloud**, heute Teil der **CNCF**.
- **Pull-Prinzip**: **Erfasst Metriken** (CPU-Last, Speicher, Netzwerk) durch regelmäßiges Abfragen.
- **Zeitreihendatenbank**: **Speichert und analysiert** Metriken über Stunden, Tage oder Wochen.

---

## 📊 **Wie funktioniert Prometheus?**

Prometheus sammelt **Metriken per Pull-Prinzip**:

| **Feature**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Pull-Prinzip**          | **Abfrage von Endpoints** (z. B. `/metrics`).                                                     |
| **Prometheus-Format**     | **Einfache Textdaten** – z. B. `http_requests_total{method="GET", handler="/"} 24591`.         |
| **Zeitreihendatenbank**   | **Speichert Metriken** für Trendanalysen.                                                          |

💡 **Beispiel-Metriken**:

```plaintext
http_requests_total{method="GET", handler="/"} 24591
process_cpu_seconds_total 342.11
```

---

## 🔍 **Abfragen und Auswerten mit PromQL**

Prometheus nutzt **PromQL** für komplexe Analysen:

| **Frage**                                  | **Beispiel**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **CPU-Last in den letzten 5 Minuten?**    | `rate(process_cpu_seconds_total[5m])`                                                          |
| **Fehler in Microservices?**               | `increase(http_requests_total{status="5xx"}[10m])`                                            |

💡 **Visualisierung**:

- **Prometheus-Webinterface** oder **Grafana-Dashboards**.

---

## 🎓 **Warum ist Prometheus interessant für DOITPi?**

Prometheus ist **ideal für DOITPi**:

| **Zielgruppe**            | **Nutzen**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Lehrkräfte**            | **Praktischer Einstieg** in Observability und DevOps.                                          |
| **Lernende**              | **Experimentieren** mit echten Monitoring-Daten.                                               |
| **Entwickler:innen**      | **Schnelles Monitoring** für IoT-Geräte oder Docker-Container.                                 |

💡 **Anwendungsfälle**:

- **IoT-Geräte überwachen**.
- **Docker-Container analysieren**.
- **Systemverhalten verstehen**.

---

## 🚀 **Prometheus in der Praxis mit DOITPi**

### **1. Prometheus installieren**

```bash
# Prometheus auf dem Raspberry Pi installieren
docker run -d --name=prometheus -p 9090:9090 prom/prometheus
```

### **2. Metriken abfragen**

💡 **Tipp**:

- Öffne `http://<IP-Adresse-des-Raspberry-Pi>:9090` im Browser.
- Nutze **PromQL** für Abfragen.

### **3. Grafana anbinden**

```bash
# Grafana für Visualisierung starten
docker run -d --name=grafana -p 3000:3000 grafana/grafana
```

---

## ❓ **Häufige Fragen zu Prometheus**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Was ist das Pull-Prinzip?**              | Prometheus **fragt Endpoints ab** – keine Push-Verbindungen.                                   |
| **Kann ich Prometheus auf dem Raspberry Pi nutzen?** | Ja! **Läuft stabil** in Docker.                                                               |
| **Was ist PromQL?**                       | **Abfragesprache** für Metriken und Analysen.                                                 |
| **Kann ich Prometheus mit Grafana nutzen?** | Ja! **Visualisierung** von Metriken.                                                          |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Prometheus installieren](link-zu-prometheus-installation)**: Prometheus auf dem Raspberry Pi einrichten.
- **[PromQL lernen](link-zu-promql)**: Metriken abfragen und analysieren.
- **[Grafana anbinden](link-zu-grafana)**: Dashboards für Monitoring erstellen.
- **[Prometheus für IoT](link-zu-prometheus-iot)**: IoT-Geräte überwachen.

---

**💡 Warum Prometheus mit DOITPi?**

- **Einfachheit**: **Schneller Einstieg** in Monitoring.
- **Flexibilität**: **Metriken für IoT, Docker, DevOps**.
- **Praktisch**: **Ideal für Bildung und Experimente**!

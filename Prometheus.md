# Prometheus

Prometheus ist ein Open-Source-Monitoring-System, das speziell dafür entwickelt wurde, **messbare Zustände und Metriken** moderner IT-Systeme zuverlässig zu erfassen, zu speichern und auszuwerten. Ursprünglich bei SoundCloud entwickelt, ist es heute ein zentrales Werkzeug der **Cloud Native Computing Foundation (CNCF)** – und ein fester Bestandteil vieler DevOps-Setups.

### Wie funktioniert Prometheus?

Prometheus sammelt Messwerte (z. B. CPU-Last, Speicherverbrauch, Netzwerktraffic) nicht durch Push-Verbindungen, sondern per **Pull-Prinzip**:  
Es ruft regelmäßig (typischerweise alle paar Sekunden) definierte **Endpoints** ab, die Metriken im sogenannten **Prometheus-Format** ausgeben – einfache Textdaten, meist unter einer URL wie `/metrics`.

Beispieltypische Metriken könnten sein:

```
http_requests_total{method="GET", handler="/"} 24591
process_cpu_seconds_total 342.11
```

Solche Metriken werden in einer **Zeitreihendatenbank (Time Series Database, TSDB)** gespeichert. Damit lassen sich Trends über Stunden, Tage oder Wochen analysieren.

### Abfragen und Auswerten

Prometheus nutzt für die Analyse eine eigene, mächtige **Abfragesprache namens PromQL**. Damit kannst du schnell komplexe Fragen beantworten, etwa:

- Wie stark ist die CPU-Last meines Webservers in den letzten 5 Minuten gestiegen?  
- Welche Microservices haben in den letzten 10 Minuten Fehler gemeldet?  

Das Ergebnis lässt sich direkt im Prometheus-Webinterface visualisieren oder an Tools wie **Grafana** anbinden – für übersichtliche Dashboards und Lernzwecke besonders attraktiv.

### Warum ist Prometheus interessant für DOITPi?

Gerade im Bildungskontext und bei Maker-Projekten auf dem Raspberry Pi bietet Prometheus einen spannenden Mehrwert:

- **Für Lehrkräfte:** Praktischer Einstieg in Observability – ein zentraler Baustein moderner Cloud- und DevOps-Architekturen.  
- **Für Lernende:** Experimentieren mit echten Monitoring-Daten, um Systemverhalten besser zu verstehen.  
- **Für Entwickler:innen:** Schnelles Aufsetzen einer Monitoring-Umgebung für IoT-Geräte oder lokale Docker-Container ohne komplizierte Einrichtung.

Kurz gesagt: Prometheus ist das Werkzeug der Wahl, wenn du **Metriken automatisiert erfassen, Trends erkennen und Systeme verstehen** willst – egal ob im Rechenzentrum oder auf dem Pi.

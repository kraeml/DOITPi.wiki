# Grafana

Grafana ist eine freie Open-Source-Software zur Visualisierung von Mess- und Betriebsdaten. Während klassische Monitoring-Tools oft nur Zahlenkolonnen liefern, verwandelt Grafana diese Daten in ansprechende, interaktive Dashboards. Perfekt also für alle, die Systeme, Sensoren oder Netzwerke im Blick behalten möchten – vom Servercluster bis zum IoT-Projekt mit Raspberry Pi.

Grafana selbst speichert keine Daten. Stattdessen verbindet es sich mit sogenannten *Datenquellen* wie Prometheus, InfluxDB, Loki oder sogar einer MySQL-Datenbank. Dort liest es Messwerte aus – etwa CPU-Last, Netzwerklatenz oder Sensortemperaturen – und stellt sie grafisch dar. Über eine webbasierte Oberfläche kannst du Dashboards direkt im Browser konfigurieren, Diagramme zusammenklicken und Alarme definieren, die dich bei kritischen Werten automatisch warnen.

Gerade im Kontext von DOITPi spielt Grafana eine zentrale Rolle:  
- Schulen und Hochschulen können damit Live-Daten aus IoT-Experimenten oder Linux-Systemen im Unterricht visualisieren.  
- Entwicklerinnen und Entwickler sehen auf einen Blick, wie stabil ihre Microservices oder Raspberry-Pi-Cluster laufen.  
- Lernende erhalten unmittelbares Feedback aus ihren Projekten – ein Temperaturwert oder eine Systemlast wird zur anschaulichen Kurve.  

Das Beste daran: Grafana ist kinderleicht zu erweitern. Hunderte Plug-ins liefern zusätzliche Diagrammtypen, Authentifizierungsoptionen oder Integrationen in DevOps-Tools wie Jenkins und GitLab. Dadurch passt sich Grafana flexibel an jede Unterrichts- oder Entwicklungsumgebung an – vom kleinen Makerspace bis zum kompletten IoT-Feldversuch.

# YAML – die menschenfreundliche Konfigurationssprache

Wenn du schon einmal mit Linux-Servern, Docker-Compose-Dateien oder Kubernetes gearbeitet hast, bist du YAML garantiert begegnet. Der Name steht rekursiv für *“YAML Ain’t Markup Language”* – und genau das drückt den Kern aus: YAML will **keine Auszeichnungssprache** wie HTML oder XML sein, sondern **eine einfache, lesbare Datenbeschreibungssprache**.  

YAML ist dafür gemacht, **Konfigurationen in Klartextform** zu beschreiben. Kein überflüssiger Ballast, keine spitzen Klammern. Alles basiert auf **Einrückungen** und **Doppelpunkt-Notation**. Typisch YAML: Eine klare Struktur, die man auch ohne Editor-Unterstützung versteht.

Ein Beispiel sagt mehr als viele Worte:

```yaml
projekt: DOITPi
beschreibung: "Open-Source-Plattform für DevOps und IoT auf dem Raspberry Pi"
module:
  - name: Webserver
    dienst: nginx
  - name: Build-System
    dienst: GitHub Actions
  - name: Monitoring
    dienst: Prometheus
netzwerk:
  ip: 192.168.1.42
  ssh: true
```

So einfach kann man eine ganze Projektumgebung beschreiben – ganz ohne Programmcode. YAML wird von vielen modernen Tools verstanden:  
- **Docker Compose** zum Definieren von Containern  
- **Ansible** für Automatisierung  
- **Kubernetes** zum Beschreiben von Deployments  
- **GitHub Actions** für CI/CD-Workflows  

Gerade für ein Projekt wie DOITPi ist YAML ideal: Du kannst damit deine gesamte Raspberry-Pi-Infrastruktur als **lesbare, versionierbare Konfigurationsdateien** abbilden. Damit lassen sich komplexe Setups automatisieren, dokumentieren und jederzeit reproduzieren – exakt so, wie man es in modernen DevOps-Umgebungen braucht.

Kurz gesagt: YAML ist **die Sprache, in der Rechner und Menschen gemeinsam verstehen, was zu tun ist** – perfekt für Automatisierung, Bildung und Entwicklung.

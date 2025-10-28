# Docker

Docker ist ein Werkzeug, das Software in kleine, abgeschlossene Einheiten packt — sogenannte Container. Ein Container enthält alles, was eine Anwendung braucht: Programmcode, Bibliotheken, Abhängigkeiten, Konfigurationsdateien. Damit läuft dieselbe Anwendung auf jedem System gleich, egal ob auf einem PC, Server oder Raspberry Pi.  

Das Grundprinzip ist einfach: Statt ein komplettes Betriebssystem in einer virtuellen Maschine zu installieren, nutzt Docker den Kernel des Host-Systems. Die Container teilen sich diesen Kernel, bleiben aber streng voneinander getrennt. Dadurch sind sie viel leichter und schneller als klassische VMs.  

Mit Docker kannst du zum Beispiel einen Webserver, eine Datenbank und deinen eigenen Code getrennt voneinander betreiben – jeder Dienst in seinem eigenen Container. Wenn du willst, kannst du diese Container mit wenigen Befehlen starten, stoppen, aktualisieren oder sogar auf andere Geräte verschieben.  

Besonders spannend für DOITPi: Docker macht es einfach, komplexe DevOps- oder IoT-Umgebungen auf dem Raspberry Pi aufzubauen. Du kannst:

- mit einem einzigen `docker-compose up` eine ganze Lernumgebung starten,  
- Sensor- oder Steuerungsanwendungen voneinander isolieren,  
- Software schnell austauschen oder neu deployen,  
- und lernst dabei ganz praktisch, wie moderne Cloud- und CI/CD-Werkzeuge funktionieren.  

Docker ist also kein Selbstzweck, sondern ein universelles Werkzeug, um Anwendungen reproduzierbar, portabel und kontrolliert laufen zu lassen – perfekt für Bildung, Entwicklung und Experimentieren.

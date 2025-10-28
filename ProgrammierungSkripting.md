### Programmierung & Skripting

Wenn du mit einem Raspberry Pi arbeitest, wirst du schnell merken: Vieles lässt sich automatisieren. Vom Systemstart bis zur Sensorsteuerung. Genau hier kommt „Programmierung & Skripting“ ins Spiel – also das Schreiben von kleinen Programmen und Shell-Skripten, die dir Arbeit abnehmen und Abläufe reproduzierbar machen.  

***

### Bash-Skripting: Grundlagen der Automatisierung mit Bash

Die Bash ist die Standard-Shell unter Linux – und damit dein täglicher Begleiter auf dem Raspberry Pi.  
Mit Bash-Skripten kannst du wiederkehrende Aufgaben automatisieren: Backups erstellen, Logdateien auswerten oder Services starten.  

Ein typisches Bash-Skript kombiniert einfache Befehle wie `ls`, `cp` oder `grep` zu einer logischen Abfolge – quasi ein Rezept, das der Rechner immer wieder gleich ausführt.  
Bash-Skripting ist ideal, um Prozesse zu verstehen, Abläufe zu dokumentieren und Fehlerquellen zu minimieren – besonders im Unterricht oder bei der Systemadministration.

***

### Python für IoT/DevOps: Warum Python so beliebt ist

Python ist auf dem Raspberry Pi vorinstalliert und gilt als die universelle Sprache für IoT und DevOps.  
Sie ist leicht lesbar, vielseitig und besitzt eine riesige Sammlung an Bibliotheken. Für den Einstieg in Automatisierung und Datenverarbeitung ist Python unschlagbar.

Typische Bibliotheken:
- `gpiozero` und `RPi.GPIO` für Hardwaresteuerung (Sensoren, LEDs, Motoren)
- `requests` für Web-APIs und IoT-Kommunikation
- `pandas` und `numpy` für Datenanalyse
- `paramiko` oder `fabric` für DevOps-Automatisierung über SSH  

Durch diese Vielfalt kannst du mit Python dieselbe Plattform für Hardware, Cloud und Infrastruktur nutzen – ganz ohne technische Brüche.

***

### YAML: Konfigurationen, so lesbar wie Klartext

YAML steht für „YAML Ain’t Markup Language“. Es ist ein einfaches, aber mächtiges Format für Konfigurationen.  
Statt komplizierter XML-Strukturen setzt YAML auf Einrückungen und Klartext.  

Ein Beispiel in DOITPi:  
- Container (Docker) oder DevOps-Workflows (Ansible, GitHub Actions) nutzen YAML, um Abläufe zu beschreiben.  
So kannst du beispielsweise festlegen, welche Services beim Start deines Raspberry Pi bereitgestellt werden, ohne eine Zeile Code zu schreiben.

***

### JupyterLab: Interaktive Programmierung mit Python

JupyterLab ist ein webbasiertes Entwicklungswerkzeug, das sich hervorragend für Unterricht, Forschung und Prototyping eignet.  
Du kannst dort Python-Code, Erklärtexte und Diagramme kombinieren – ideal, um Experimente zu dokumentieren und Ergebnisse live darzustellen.  

Typische Einsatzszenarien:
- Datenanalyse und Visualisierung
- Dokumentation von IoT-Messreihen
- Schritt-für-Schritt-Erklärungen im Unterricht  
JupyterLab macht Programmieren interaktiv: Du führst Code-Zellen direkt aus, siehst das Ergebnis sofort und kannst alles kommentieren – perfekt für Lernen und Lehren mit DOITPi.

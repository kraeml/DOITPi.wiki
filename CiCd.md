# CD/CI – Continuous Delivery & Continuous Integration

CD/CI (oft als CI/CD geschrieben) beschreibt keine einzelne Software, sondern ein Prinzip, wie moderne Softwareentwicklung abläuft.

Stell dir vor, du arbeitest mit anderen an einem Projekt – vielleicht einem Python-Skript, das IoT-Daten vom Raspberry Pi sammelt. Früher hätte jede Person ihren Code lokal getestet und irgendwann alles manuell zusammengeführt. Das führte fast immer zu Chaos: inkompatible Versionen, vergessene Tests, kaputte Builds.

## Continuous Integration (CI)

Beim CI-Teil geht’s darum, Codeänderungen **ständig zu integrieren** und **automatisch zu prüfen**.  
Jede Änderung, die jemand in ein Git-Repository pusht, löst automatisch diese Schritte aus:

- Quellcode wird gebaut (z. B. mit `make` oder `cmake`).
- Unit-Tests werden automatisch ausgeführt.
- Statische Codeanalyse prüft Stil und potenzielle Fehler.
- Das Ergebnis (OK oder Fehler) wird dem Entwickler sofort gemeldet.

Das Ziel: Fehler früh erkennen – **bevor** sie sich im Projekt ausbreiten.

## Continuous Delivery (CD)

Continuous Delivery geht einen Schritt weiter: Wenn der Code alle Tests besteht, wird er **automatisch bereitgestellt** – zunächst auf einer Testumgebung, später vielleicht auch in Produktion.  
Je nach Setup kann das heißen:

- Das neue Docker-Image wird automatisch gebaut und deployt.  
- Das frisch getestete Python-Script landet direkt auf deinem Raspberry Pi im Netzwerk.  
- Oder eine Webanwendung wird automatisch auf einen Testserver hochgeladen.

Damit bleibt Software **stets aktuell**, und neue Features landen schnell beim Benutzer.

***

## Warum das für DOITPi spannend ist

DOITPi bietet dir die passende Umgebung, um CI/CD auf dem Raspberry Pi zu erleben.  
Ein lokaler Git-Server, automatische Build-Skripte und Docker-Support sind möglich.

Fun Fact: DOITPi wurde mit einer CI/CD-Pipeline erstellt.

Du lernst also nicht nur, wie man Software entwickelt, sondern auch, wie man sie robust, reproduzierbar und automatisiert ausliefert – genau das, worum es in modernen DevOps-Prozessen geht.

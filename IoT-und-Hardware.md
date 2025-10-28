# IoT und Hardware

IoT (Internet der Dinge) beschreibt ein Netzwerk physischer Geräte wie Sensoren, Aktoren, und Mikrocontroller, die über das Internet vernetzt sind, um Daten zu erfassen, auszutauschen und automatisiert zu reagieren. Anwendungsfälle reichen vom Smart Home, über Industrieautomation bis zur Echtzeit-Überwachung von Lieferketten oder Umgebungsparametern. Sensoren messen physikalische Größen, Aktoren setzen Befehle mechanisch oder elektrisch um. Im Raspberry Pi werden Sensoren und Aktoren meist über Schnittstellen wie GPIO (General Purpose Input/Output) oder den I²C-Bus gesteuert.

Der GPIO-Port des Raspberry Pi kommuniziert mit der Außenwelt, indem er digitale Signale als Ein- oder Ausgang handhabt – so können Sensoren ausgelesen oder Aktoren geschaltet werden. Mit dem I²C-Bus lassen sich mehrere Sensoren über zwei Datenleitungen (SDA und SCL) mit dem Pi verbinden, wodurch eine einfache und effiziente Erweiterung möglich wird.

MQTT (Message Queuing Telemetry Transport) ist ein leichtgewichtiges Netzwerkprotokoll, das speziell für IoT-Anwendungen entwickelt wurde. Es basiert auf einem Publish-Subscribe-Modell, bei dem Geräte Daten an einen zentralen Broker senden (Publisher) oder Daten von dort empfangen (Subscriber). MQTT ermöglicht eine zuverlässige, ressourcenschonende Kommunikation auch bei instabilen Netzwerken und ist ein de facto Standard für die Übertragung von Sensordaten und Befehlen in IoT-Projekten.

PlatformIO ist eine moderne Entwicklungsumgebung für das Programmieren von Mikrocontrollern wie ESP32 oder ESP8266, die dank umfangreicher Bibliotheken und Tools das Entwickeln, Testen und Hochladen von Firmware erleichtert. ESPHome ist eine benutzerfreundliche Firmware-Plattform, die auf ESP-Chips läuft und speziell für IoT-Anwendungen gedacht ist. Sie ermöglicht das einfache Einbinden und Steuern von Sensoren und Aktoren über eine leicht konfigurierbare YAML-Syntax, ideal für automatisierte Smart-Home-Setups.

DOITPi ist ein Open-Source-Projekt, das insbesondere Bildungseinrichtungen, Entwickler:innen und Lernenden eine sofort einsatzbereite Plattform für DevOps- und IoT-Projekte auf dem Raspberry Pi bietet. Es reduziert die typische Komplexität in der Einrichtung und macht den Einstieg in Linux, IoT-Hardware und moderne Programmier-Tools schnell und praktisch.

Zusammengefasst:

| Thema                | Erklärung                                                                                                                           |
|----------------------|------------------------------------------------------------------------------------------------------------------------------------|
| IoT                  | Netzwerk vernetzter physischer Geräte (Sensoren & Aktoren) für Datenerfassung, Steuerung und Automatisierung.                        |
| Sensoren/Aktoren     | Sensoren messen Umweltparameter, Aktoren führen Aktionen aus; angesteuert über GPIO oder I²C am Raspberry Pi.                        |
| GPIO                 | General Purpose Input/Output-Pins am Raspberry Pi für einfache digitale Ein- und Ausgänge zur Steuerung von Elektronik.              |
| MQTT                 | Leichtgewichtiges Kommunikationsprotokoll im Publish-Subscribe-Modell, ideal für zuverlässigen Datenaustausch in IoT-Netzen.         |
| I²C-Setup            | I²C ist ein serieller Bus mit zwei Leitungen (SDA, SCL), über den mehrere Sensoren an den Raspberry Pi angeschlossen und angesprochen werden können. |
| PlatformIO/ESPHome   | PlatformIO: Entwicklungsumgebung für Mikrocontroller-Programmierung. ESPHome: Firmware-Tool zum einfachen Einbinden von Sensoren/Aktoren auf ESP32/ESP8266.                                |
| DOITPi                | Fertige, automatisierte DevOps- und IoT-Plattform auf Raspberry Pi für Bildung und Entwicklung.                                      |

Diese Erklärungen sind im Stil von Michael Kofler gehalten und adressieren vor allem Lernende und Entwickler:innen, die praxisnah mit Raspberry Pi und IoT-Technologie arbeiten wollen, wie es DOITPi anbietet.[1][2][3][4][8][9]

[1](https://www.echolon.de/de/blog/das-mqtt-protokoll-im-iot/)
[2](https://cbrell.de/blog/was-ist-iot-internet-of-things/)
[3](https://www.elektronik-kompendium.de/sites/net/2204051.htm)
[4](https://de.rs-online.com/web/content/discovery-portal/produktratgeber/internet-der-dinge-leitfaden)
[5](https://innohub13.de/index.html%3Fp=4406.html)
[6](https://mindsquare.de/knowhow/internet-of-things/)
[7](https://de.wikipedia.org/wiki/MQTT)
[8](https://courses.minnalearn.com/de/courses/emerging-technologies/the-internet-of-things/how-does-iot-work/)
[9](https://www.a1.digital/de/knowledge-hub/mqtt-die-bedeutung-des-protokolls-erklart/)
[10](https://www.splashtop.com/de/blog/what-is-iot)
# Was ist MQTT?**

MQTT (Message Queuing Telemetry Transport) ist ein leichtgewichtiges Nachrichtenprotokoll, das speziell für kleine Geräte und unzuverlässige Netzwerke entwickelt wurde – also perfekt für IoT-Projekte auf dem Raspberry Pi. Statt dass Geräte direkt miteinander kommunizieren, läuft alles über einen zentralen **Broker**. Diese Architektur nennt man *Publisher-Subscriber-Modell*.

Ein Beispiel:  
Ein Sensor misst die Raumtemperatur und veröffentlicht diese Daten an ein bestimmtes Thema (Topic), etwa `haus/wohnzimmer/temperatur`. Andere Geräte – zum Beispiel ein Dashboard oder ein Lüftungssystem – können dieses Topic abonnieren und erhalten automatisch Updates, wenn sich der Wert ändert. Der Vorteil: Kein Polling, kein unnötiger Traffic, extrem effizient.

Technisch arbeitet MQTT über TCP/IP und verwendet minimale Header-Daten. Dadurch ist es hervorragend geeignet für Systeme mit begrenzter Bandbreite und Energieverbrauch – wie etwa bei batteriebetriebenen Sensoren im Smart Home.

MQTT kennt drei Dienstgüte-Stufen (QoS):

- **QoS 0:** Die Nachricht wird „best effort“ gesendet – ohne Bestätigung.  
- **QoS 1:** Der Absender erwartet eine Empfangsbestätigung.  
- **QoS 2:** Die Nachricht wird garantiert genau einmal zugestellt – das ist die sicherste, aber auch langsamste Variante.

Für viele IoT-Projekte genügt bereits QoS 0 oder 1.  

Und das Beste: MQTT ist einfach auszuprobieren. Mit DOITPi kannst du in Minuten einen MQTT-Broker (z. B. *Mosquitto*) starten und sofort Sensoren, Aktoren oder Testclients anbinden. Keine komplizierte Konfiguration, kein manuelles Setup – ideal, um erste Prototypen zu bauen oder in der Lehre das IoT-Prinzip zu verstehen.

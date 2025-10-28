**Was ist I²C?**

Der I²C‑Bus (gesprochen: *I‑Quadrat‑C* oder *I‑Two‑C*) ist ein genial einfaches Kommunikationsprotokoll, das es Mikrocontrollern – wie dem Raspberry Pi oder einem Arduino – ermöglicht, mit Sensoren, Displays oder anderen Chips zu sprechen. Entwickelt wurde es ursprünglich von Philips in den 1980er‑Jahren, heute gehört es praktisch zur Grundausstattung jeder Embedded‑Plattform.  

Das Prinzip ist schnell erklärt: Anstatt für jedes Gerät eigene Kabel zu benötigen, teilt sich beim I²C‑Bus alles auf nur **zwei Leitungen**:  
- **SDA (Serial Data)** für die Datenübertragung  
- **SCL (Serial Clock)** für das Taktsignal  

Damit lassen sich auf demselben Bus mehrere Geräte anschließen – meist bis zu 127. Jedes Gerät erhält eine eindeutige Adresse, über die es angesprochen wird. Der Raspberry Pi fungiert dabei typischerweise als *Master*, der Sensoren oder Aktoren (die *Slaves*) abfragt oder steuert.  

Ein Beispiel: Du hast am Raspberry Pi einen Temperatursensor (z. B. BME280) und ein OLED‑Display hängen. Beide teilen sich die beiden I²C‑Leitungen – du musst nur darauf achten, dass jede Komponente eine andere Adresse besitzt. Mit Linux‑Tools wie `i2cdetect` kannst du prüfen, welche Geräte am Bus hängen.  

Die Vorteile liegen auf der Hand:
- Kaum Verkabelungsaufwand (nur 2 Signalleitungen plus Stromversorgung)  
- Gute Unterstützung in allen gängigen Linux‑Distributionen und Programmiersprachen  
- Ideal für kleine, stromsparende IoT‑Setups  

Gerade im Kontext von DOITPi passt I²C perfekt: Du kannst mit minimaler Hardware‑Anbindung Umweltdaten erfassen, Motoren steuern oder Displays ansteuern – und das alles automatisierbar über Skripte, Container oder CI‑Pipelines. So verschmelzen praktische Elektronikprojekte mit der DevOps‑Welt zu einem nahtlosen Lern‑ und Entwicklungsumfeld.  

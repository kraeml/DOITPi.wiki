# Node-RED – visuelle Programmierung für das Internet der Dinge

Node-RED ist ein grafisches Programmierwerkzeug, das ursprünglich von IBM entwickelt wurde und inzwischen als Open‑Source‑Projekt weitergeführt wird. Es wurde speziell dafür geschaffen, Geräte, APIs und Online‑Dienste miteinander zu verknüpfen – also genau das, was man im Bereich Internet of Things (IoT) braucht.  

Anstatt endlos Code zu schreiben, ziehst du in Node‑RED einfach **Bausteine (Nodes)** auf eine Arbeitsfläche und verbindest sie mit Linien zu einem **Flow**. Jeder Baustein hat eine bestimmte Aufgabe: etwa das Einlesen eines Sensors, das Verarbeiten von Daten oder das Senden einer Nachricht an einen Webservice. Dabei kannst du eigene Logik mit JavaScript hinzufügen, wenn du möchtest – musst aber nicht.

## Wie Node-RED arbeitet

Im Kern basiert Node‑RED auf **Node.js**, läuft also auf praktisch jeder Plattform, auch auf kleinen Geräten wie dem Raspberry Pi. Nach der Installation erreichst du das Web‑Interface über den Browser. Dort baust du deine Flows visuell zusammen, klickst auf **Deploy**, und schon läuft das Ganze – ohne komplizierte Kompilierung oder Neustarts.  

Ein typisches Beispiel:  

- Du liest per MQTT Sensordaten eines ESP32 ein.  
- Filterst Werte über einem bestimmten Schwellenwert.  
- Lässt dir die Ergebnisse per Telegram‑Bot oder Dashboard anzeigen.  

So entsteht Automatisierung, die sonst viele Stunden Codearbeit kosten würde.

## Warum Node-RED perfekt zu DOITPi passt

Gerade im Kontext von DOITPi spielt Node‑RED seine Stärken aus:  

- Lehrkräfte können damit IoT‑ und Automatisierungsprojekte leicht vermitteln.  
- Lernende bekommen sofort sichtbare Ergebnisse und verstehen schnell die Zusammenhänge zwischen Hardware, Software und Cloud‑Diensten.  
- Entwickler:innen nutzen Node‑RED, um Prototypen zu bauen oder REST‑APIs und Docker‑Container elegant miteinander zu verbinden.  

Kurz gesagt: Node‑RED ist für DOITPi das, was Lego Mindstorms für den Informatikunterricht war – nur viel flexibler und offener.  

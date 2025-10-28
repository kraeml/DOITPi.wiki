# Node-RED – Visuelle Programmierung für IoT

**Node-RED** ist ein **grafisches Programmierwerkzeug**, das ursprünglich von **IBM** entwickelt wurde und heute als **Open-Source-Projekt** weitergeführt wird. Es wurde speziell dafür geschaffen, **Geräte, APIs und Online-Dienste** miteinander zu verknüpfen – perfekt für **IoT-Projekte**.

💡 **Kernprinzip von Node-RED**:

- **Visuelle Programmierung**: Statt Code zu schreiben, **ziehst du Bausteine (Nodes)** auf eine Arbeitsfläche und verbindest sie zu einem **Flow**.
- **Flexibilität**: Jeder Baustein hat eine **spezifische Aufgabe** (z. B. Sensordaten einlesen, Daten verarbeiten, Nachrichten senden).
- **Erweiterbar**: Du kannst **eigene Logik mit JavaScript** hinzufügen – musst es aber nicht.

---

## 🔧 **Wie Node-RED funktioniert**

Node-RED basiert auf **Node.js** und läuft auf **praktisch jeder Plattform** – auch auf dem **Raspberry Pi**.

| **Feature**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Web-Interface**         | Du baust deine Flows **visuell im Browser** zusammen.                                          |
| **Deploy mit einem Klick** | Keine komplizierte Kompilierung – einfach **Deploy** klicken, und dein Flow läuft.         |
| **Echtzeit-Feedback**      | Sieh sofort, ob deine Flows funktionieren.                                                     |

💬 **Beispiel-Flow**:

1. **MQTT-Sensordaten** eines ESP32 einlesen.
2. **Werte filtern** (z. B. Schwellenwert für Temperatur).
3. **Ergebnisse anzeigen** (z. B. per Telegram-Bot oder Dashboard).

---

## 🎯 **Warum Node-RED perfekt zu DOITPi passt**

Node-RED ist **ideal für DOITPi**, weil es:

| **Zielgruppe**            | **Nutzen**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Lehrkräfte**            | IoT- und Automatisierungsprojekte **leicht vermitteln**.                                      |
| **Lernende**              | **Sofort sichtbare Ergebnisse** – Zusammenhänge zwischen Hardware, Software und Cloud-Diensten verstehen. |
| **Entwickler:innen**      | Prototypen bauen oder **REST-APIs und Docker-Container** elegant verbinden.                   |

💡 **Fun Fact**:

Node-RED ist für DOITPi das, was **Lego Mindstorms für den Informatikunterricht** war – nur **flexibler und offener**.

---

## 🚀 **Node-RED in der Praxis mit DOITPi**

### **1. Node-RED installieren**

```bash
sudo apt update
sudo apt install -y node-red
```

### **2. Node-RED starten**

```bash
node-red-start
```

💡 **Tipp**:

Node-RED ist auf DOITPi **vorinstalliert** und läuft unter:

👉 [http://<deine-pi-ip>:1880](http://<deine-pi-ip>:1880)

### **3. Einfacher Flow: MQTT-Daten verarbeiten**

1. **MQTT-Node** hinzufügen (z. B. für Topic `haus/wohnzimmer/temperatur`).
2. **Function-Node** einfügen, um Daten zu filtern:

   ```javascript
   if (msg.payload > 25) {
       msg.payload = "Zu warm!";
       return msg;
   }
   ```

3. **Debug-Node** hinzufügen, um Ergebnisse anzuzeigen.

---

## ❓ **Häufige Fragen zu Node-RED**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Brauche ich Programmierkenntnisse?**     | Nein! Node-RED ist **Low-Code** – du kannst ohne Code loslegen.                                |
| **Kann ich Node-RED auf dem Raspberry Pi nutzen?** | Ja! Node-RED ist auf DOITPi **vorinstalliert** und läuft stabil.                              |
| **Wie erweitere ich Node-RED?**           | Installiere **Nodes aus der Palette** (z. B. für MQTT, Telegram, Datenbanken).                |
| **Kann ich Flows speichern?**             | Ja! Flows werden als **JSON-Dateien** gespeichert und können exportiert/importiert werden.    |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Node-RED-Grundlagen](link-zu-node-red-grundlagen)**: Flows, Nodes und Deployments verstehen.
- **[Node-RED & MQTT](link-zu-node-red-mqtt)**: IoT-Daten mit MQTT verarbeiten.
- **[Node-RED & Docker](link-zu-node-red-docker)**: Containerisierte Node-RED-Instanzen nutzen.
- **[Eigene Nodes entwickeln](link-zu-node-red-nodes)**: Node-RED mit eigenen Funktionen erweitern.

---

**💡 Warum Node-RED mit DOITPi?**

- **Einfachheit**: Visuelle Programmierung **ohne Code** – ideal für Einsteiger:innen.
- **Flexibilität**: Von einfachen IoT-Projekten bis zu komplexen Automatisierungen.
- **Praktisch**: Perfekt für **Schulprojekte, Prototypen und Experimente**!

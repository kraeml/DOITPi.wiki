# direnv – Automatische Umgebungen für deine Shell

**direnv** ist ein **kleines, aber geniales Tool**, das **Umgebungsvariablen automatisch verwaltet** – abhängig vom aktuellen Verzeichnis.

💡 **Was ist direnv?**

- **Automatische Umgebungen**: Setzt **Umgebungsvariablen** beim Betreten eines Verzeichnisses.
- **Shell-Integration**: Funktioniert mit **bash, zsh, fish** und mehr.
- **Sicher**: Variablen werden **automatisch entfernt**, wenn du das Verzeichnis verlässt.

---

## 🔧 **Wie funktioniert direnv?**

direnv ist **einfach zu nutzen**:

| **Schritt**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **1. Installation**        | Installiere direnv mit `sudo apt install direnv`.                                              |
| **2. Shell-Integration**  | Aktiviere direnv in deiner Shell: `eval "$(direnv hook bash)"`.                                 |
| **3. .envrc-Datei anlegen** | Definiere Umgebungsvariablen in der Datei `.envrc`.                                           |
| **4. Datei erlauben**     | Erlaube die Datei mit `direnv allow`.                                                            |

💬 **Beispiel**:

```bash
# .envrc-Datei im Projektverzeichnis
export DATABASE_URL="postgres://user:pass@localhost/db"
export FLASK_ENV=development
```

---

## 🎓 **Warum ist direnv praktisch für DOITPi?**

direnv ist **ideal für DOITPi-Projekte**:

| **Vorteil**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Projekt-spezifische Variablen** | Jedes Projekt hat **eigene Umgebungsvariablen** (z. B. Tokens, Pfade, Docker-Settings).        |
| **Sichere Trennung**      | Keine **globalen Änderungen** – Variablen werden beim Verlassen des Verzeichnisses entfernt.   |
| **Reproduzierbar**        | **Saubere, nachvollziehbare Umgebung** für Unterricht und Prototyping.                        |

💡 **Anwendungsfälle**:

- **DevOps-Projekte**: Unterschiedliche Umgebungen für verschiedene Services.
- **IoT-Prototypen**: Einfaches Wechseln zwischen Entwicklungsumgebungen.
- **Unterricht/Workshops**: Lernende erhalten eine **vorkonfigurierte Umgebung**.

---

## 🚀 **direnv in der Praxis mit DOITPi**

### **1. Installation**

```bash
sudo apt install direnv
```

### **2. Shell-Integration**

```bash
eval "$(direnv hook bash)"
```

### **3. .envrc-Datei erstellen**

```bash
# Beispiel: .envrc für ein Python-Projekt
export PYTHONPATH="/home/pi/myproject"
export FLASK_APP="app.py"
```

### **4. Datei erlauben**

```bash
direnv allow
```

---

## ❓ **Häufige Fragen zu direnv**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Kann ich direnv auf dem Raspberry Pi nutzen?** | Ja! direnv läuft **stabil** auf dem Raspberry Pi.                                             |
| **Wie aktiviere ich direnv in meiner Shell?** | Mit `eval "$(direnv hook bash)"` (für bash).                                                   |
| **Was passiert, wenn ich das Verzeichnis verlasse?** | Die Variablen werden **automatisch entfernt**.                                               |
| **Kann ich direnv für Docker-Projekte nutzen?** | Ja! Ideal für **Docker-Umgebungsvariablen**.                                                   |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[direnv installieren](link-zu-direnv-installation)**: direnv auf dem Raspberry Pi einrichten.
- **[direnv für DevOps](link-zu-direnv-devops)**: Umgebungsvariablen für DevOps-Projekte verwalten.
- **[direnv für IoT](link-zu-direnv-iot)**: Umgebungen für IoT-Prototypen einrichten.
- **[direnv im Unterricht](link-zu-direnv-unterricht)**: Saubere Umgebungen für Lernende bereitstellen.

---

**💡 Warum direnv mit DOITPi?**

- **Einfachheit**: direnv ist **leichtgewichtig und einfach zu nutzen**.
- **Sicherheit**: **Keine globalen Änderungen** – Variablen sind projektbezogen.
- **Praktisch**: Ideal für **Unterricht, Workshops und Prototyping**!

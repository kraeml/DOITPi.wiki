# Bash – Die Standard-Shell für Linux und Raspberry Pi

**Bash** (*Bourne-again shell*) ist der **Standard-Kommandointerpreter** unter Linux – und damit auch auf dem **Raspberry Pi**.

💡 **Was ist Bash?**

- **Kommandozeilen-Interpreter**: Liest deine Eingaben und führt Befehle aus (z. B. `ls`, `cd`, `sudo apt install`).
- **Skriptsprache**: Ermöglicht das **Automatisieren von Aufgaben** durch Skripte.

---

## 🔧 **Bash als Kommandozeile**

Bash ist dein **täglicher Begleiter** im Terminal:

| **Funktion**               | **Beispiel**                                                                                     |
|----------------------------|-------------------------------------------------------------------------------------------------|
| **Befehle ausführen**      | `ls`, `cd`, `sudo apt install`                                                                 |
| **Dateien verwalten**      | `cp`, `mv`, `rm`                                                                               |
| **System steuern**         | `systemctl`, `journalctl`                                                                      |

---

## 📜 **Bash als Skriptsprache**

Bash ist auch eine **Skriptsprache** – perfekt für **Automatisierung**:

💡 **Vorteile von Bash-Skripten**:

- **Einfach zu lernen**: Keine komplexe Syntax.
- **Mächtig**: Kann **Systembefehle kombinieren** und **Logik abbilden**.
- **Praktisch**: Ideal für **Backups, IoT-Steuerung oder Software-Updates**.

💬 **Beispiel-Skript**:

```bash
#!/bin/bash
echo "Starte Backup..."
tar -czf backup.tar.gz /home/pi/projekt
echo "Fertig!"
```

---

## 🎓 **Warum Bash für DOITPi?**

Bash ist **ideal für DOITPi**, weil sie:

- **Automatisierung** ermöglicht (z. B. für **Backups, IoT-Sensoren oder Software-Updates**).
- **Reproduzierbare Abläufe** schafft – perfekt für **Unterricht und Entwicklung**.
- **Linux-Grundlagen** vermittelt – ein **Must-Have** für DevOps und IoT.

💡 **Praktische Anwendungen**:

- **Regelmäßige Backups** erstellen.
- **IoT-Sensoren** auslesen und verarbeiten.
- **Software-Updates** auf mehreren Raspberry Pis gleichzeitig durchführen.

---

## 🚀 **Bash in der Praxis mit DOITPi**

### **1. Bash-Skript erstellen**

```bash
nano mein_skript.sh
```

💡 **Inhalt**:

```bash
#!/bin/bash
echo "Hallo DOITPi!"
```

### **2. Skript ausführbar machen**

```bash
chmod +x mein_skript.sh
```

### **3. Skript ausführen**

```bash
./mein_skript.sh
```

---

## ❓ **Häufige Fragen zu Bash**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Was ist der Unterschied zwischen Bash und anderen Shells?** | Bash ist die **Standard-Shell** unter Linux und bietet **Skriptfähigkeiten**.                  |
| **Kann ich Bash auf dem Raspberry Pi nutzen?** | Ja! Bash ist **vorinstalliert** und läuft auf jedem Raspberry Pi.                              |
| **Wie schreibe ich ein Bash-Skript?**      | Beginne mit `#!/bin/bash` und speichere es als `.sh`-Datei.                                   |
| **Wie führe ich ein Bash-Skript aus?**     | Mit `chmod +x skript.sh` und `./skript.sh`.                                                    |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Bash-Grundlagen](link-zu-bash-grundlagen)**: Befehle und Skripting verstehen.
- **[Bash und Automatisierung](link-zu-bash-automatisierung)**: Skripte für Backups und IoT nutzen.
- **[Bash und DevOps](link-zu-bash-devops)**: Bash in DevOps-Workflows integrieren.

---

**💡 Warum Bash mit DOITPi?**

- **Einfachheit**: Bash ist **einfach zu lernen** – ideal für Einsteiger:innen.
- **Flexibilität**: Von **einfachen Befehlen** bis zu **komplexen Skripten**.
- **Praktisch**: Bash ist das **Schweizer Taschenmesser** für Linux und Raspberry Pi!

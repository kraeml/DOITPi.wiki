# Linux-Konfiguration – Systemeinstellungen für DOITPi

**Linux-Konfiguration** bedeutet, ein **Linux-System** an **individuelle Bedürfnisse** anzupassen – durch **Konfigurationsdateien, Befehle und Systemverständnis**.

💡 **Was ist Linux-Konfiguration?**

- **Anpassung**: Systemeinstellungen für **Programme, Nutzer:innen und Hardware** optimieren.
- **Konfigurationsdateien**: Zentrale Einstellungen in **/etc** und **Home-Verzeichnissen**.
- **Befehle und Tools**: Nutzung von **nano, vim, systemctl** und mehr.

---

## 🔧 **Was steckt hinter der Linux-Konfiguration?**

Linux-Konfiguration ist das **Feinjustieren** des Systems:

| **Aspekt**               | **Beschreibung**                                                                                     |
|--------------------------|-------------------------------------------------------------------------------------------------|
| **Konfigurationsdateien** | **/etc** ist die **Schaltzentrale** für systemweite Einstellungen (Netzwerk, Benutzer:innen, Dienste). |
| **Befehle**             | **nano, vim, systemctl** – für Editieren, Starten und Stoppen von Diensten.                   |
| **Dateisystem**         | **/usr/bin** (Programme), **/home** (persönliche Daten), **/proc** (Hardware-Infos).          |

💡 **Beispiel**:

- **Netzwerk**: `/etc/network/interfaces`
- **SSH**: `/etc/ssh/sshd_config`
- **Benutzereinstellungen**: `~/.bashrc`

---

## 📂 **Typische Konfigurationsdateien**

| **Datei**                     | **Zweck**                                                                                     |
|-------------------------------|---------------------------------------------------------------------------------------------|
| `/etc/passwd`                 | **Benutzerverwaltung**                                                                       |
| `/etc/network/interfaces`     | **Netzwerkeinstellungen**                                                                   |
| `/etc/ssh/sshd_config`        | **SSH-Konfiguration**                                                                       |
| `/etc/fstab`                  | **Festplatten- und Mount-Optionen**                                                         |
| `~/.bashrc`, `~/.profile`     | **Benutzerspezifische Shell-Einstellungen**                                                 |

---

## 🎓 **Worauf kommt es beim Konfigurieren an?**

| **Prinzip**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Systemweite vs. benutzerspezifische Einstellungen** | **/etc** (für alle), **~/.datei** (nur für Nutzer:in).                                         |
| **Sorgfalt und Dokumentation** | **Sicherungskopien** anlegen – Fehler können das System lahmlegen.                          |
| **Transparenz**           | **Textdateien** – einfach zu bearbeiten und nachzuvollziehen.                                |

💡 **Tipp**:

```bash
# Konfigurationsdatei bearbeiten
sudo nano /etc/ssh/sshd_config
```

---

## 🚀 **Linux-Konfiguration in der Praxis mit DOITPi**

### **1. Netzwerkeinstellungen anpassen**

```bash
# Netzwerkkonfiguration bearbeiten
sudo nano /etc/network/interfaces
```

### **2. SSH-Konfiguration ändern**

```bash
# SSH-Konfiguration bearbeiten
sudo nano /etc/ssh/sshd_config
```

### **3. Benutzereinstellungen anpassen**

```bash
# Benutzerspezifische Einstellungen bearbeiten
nano ~/.bashrc
```

---

## ❓ **Häufige Fragen zur Linux-Konfiguration**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Wo finde ich systemweite Konfigurationen?** | Im Verzeichnis **/etc**.                                                                       |
| **Wie sichere ich Konfigurationsdateien?** | Mit `cp /etc/datei /etc/datei.backup`.                                                        |
| **Kann ich Konfigurationen mit GUI-Tools ändern?** | Ja, aber **Textdateien** bieten mehr Kontrolle.                                               |
| **Was mache ich bei Fehlern?**           | **Sicherung zurückspielen** oder Fehler mit `journalctl` analysieren.                         |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Linux-Grundlagen](link-zu-linux-grundlagen)**: Dateisystem und Befehle verstehen.
- **[Konfigurationsdateien](link-zu-konfigurationsdateien)**: Wichtige Dateien kennenlernen.
- **[Systemdienste verwalten](link-zu-systemdienste)**: Dienste mit `systemctl` steuern.
- **[Sicherungen erstellen](link-zu-sicherungen)**: Konfigurationen sichern und wiederherstellen.

---

**💡 Warum Linux-Konfiguration mit DOITPi?**

- **Flexibilität**: **Anpassbar** für jedes Projekt – von IoT bis zum Schulserver.
- **Transparenz**: **Textbasierte Konfiguration** – einfach zu verstehen und zu ändern.
- **Praktisch**: **Schneller Einstieg** in Linux-Systeme!

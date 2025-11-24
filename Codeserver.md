# 🚀 Code Server – VS Code im Browser für DOITPi (Stand: November 2025)

- **Ziel**: Lerne, wie du **VS Code als Webanwendung** auf deinem DOITPi-System nutzt – **ohne lokale Installation**, plattformunabhängig und mit voller Funktionalität.
- **Zielgruppe**: Einsteiger:innen, Lehrkräfte, Entwickler:innen (DevOps/IoT), Maker.
- **Motivation**: In **10 Minuten** zum laufenden Code Server – ideal für **Lernumgebungen, kollaboratives Arbeiten und DevOps-Workflows**!

---

## 💡 Was ist Code Server?

Code Server ist eine **quelloffene Software**, die **Visual Studio Code (VS Code) als Webanwendung** bereitstellt.

- **VS Code im Browser**: Läuft auf einem **Server** (z. B. Raspberry Pi, Cloud oder lokaler Rechner).
- **Plattformunabhängig**: Nur ein **Webbrowser** nötig – egal ob Windows, macOS, Linux oder Tablet.
- **Vollständige VS Code-Funktionen**: **Syntaxhighlighting, Erweiterungen, Terminal, Git-Integration** – alles wie gewohnt.

💡 **Neu 2025**:

- **Stabilere Performance** auf Raspberry Pi 4/5, besonders mit **NVMe-SSD** oder USB-3.0-Speicher.
- **Erweiterte Sicherheitsoptionen** (TLS, Reverse Proxy, Docker-Integration) für den sicheren Betrieb.
- **Offizielle Docker-Images** für einfache Bereitstellung und Skalierung.

---

## 🌐 Warum ist Code Server spannend?

| **Vorteil**                     | **Beschreibung**                                                                                     |
|---------------------------------|-----------------------------------------------------------------------------------------------------|
| **Gleiche Entwicklungsumgebung** | Alle Nutzer:innen arbeiten mit **derselben VS Code-Umgebung** – ideal für Schulen und Teams.       |
| **Keine lokale Installation**   | Nur ein **Browser** nötig – keine Abhängigkeit vom Endgerät.                                        |
| **Vollständige VS Code-Features** | **Erweiterungen, Debugging, Terminal, Git** – alles wie in der Desktop-Version.                     |
| **Sicherer Betrieb**           | **Passwortschutz, TLS, Docker-Isolation** – sicher auch für den Einsatz im Internet.      |

---

## 🔧 Wie funktioniert Code Server?

Code Server besteht aus **Server- und Client-Komponente**:

| **Komponente**       | **Beschreibung**                                                                                     |
|----------------------|-----------------------------------------------------------------------------------------------------|
| **Server**           | Läuft als **Webserver** mit VS Code-Instanz (z. B. auf dem Raspberry Pi oder in Docker).             |
| **Client**           | Wird im **Browser** geöffnet – Änderungen werden sofort am Server gespeichert.                     |

💡 **Beispiel**:

- **Projektverzeichnis**: Änderungen werden direkt im **DOITPi-System** oder einem anderen Linux-Gerät gespeichert.
- **Sicherer Betrieb**: Über **SSH, Docker oder Reverse Proxy** (z. B. Nginx) sicher betreiben.

---

## 🎓 Warum Code Server zu DOITPi passt

| **Zielgruppe**            | **Nutzen**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Lernende**              | **Parallel an Projekten arbeiten** – ohne lokale Installation.                                |
| **Lehrkräfte**            | **Zentrale Verwaltung** von Tools, Extensions und Einstellungen.                              |
| **DevOps/Entwickler:innen** | **CI/CD-Skripte, Container oder IoT-Steuerungen** direkt entwickeln und testen.               |

💡 **Vorteile**:

- **Keine manuelle Installation** auf dem Raspberry Pi nötig – DOITPi bringt Code Server **vorinstalliert** mit.
- **Kollaboratives Arbeiten** in Echtzeit – perfekt für **Schulprojekte oder Teamarbeit**.
- **Perfekt für DevOps-Workflows** – direkt im Browser entwickeln, testen und deployen.

---

## 🚀 Code Server in der Praxis mit DOITPi

### **1. Code Server aktivieren**

Da Code Server auf DOITPi **vorinstalliert, aber deaktiviert** ist, musst du ihn zunächst starten und das Passwort ändern:

```bash
# Status prüfen
sudo systemctl status codeserver.service

# Code Server starten
sudo systemctl start codeserver.service
```

### **2. Passwort ändern**

1. Öffne die Konfigurationsdatei:

   ```bash
   sudo nano /home/pi/.config/code-server/config.yaml
   ```

2. Ändere das Passwort im Feld `password:` und speichere die Datei.
3. Starte den Dienst neu:

   ```bash
   sudo systemctl restart codeserver.service
   ```

### **3. Im Browser öffnen**

- Öffne `http://<IP-Adresse-des-Raspberry-Pi>:8080` im Browser.
- Melde dich mit dem neuen Passwort an.

![Codeserver auf DOITPi](./pictures/25_codeserver_screenshot.png)

💡 **Tipp**:

- Nutze **Docker** für eine isolierte Umgebung:

  ```bash
  docker run -d -p 8080:8080 -v "$PWD:/home/coder/project" -u "$(id -u):$(id -g)" -e PASSWORD=dein_passwort lscr.io/linuxserver/code-server:latest
  ```

  So kannst du Code Server **sicher und skalierbar** betreiben.

---

## ❓ Häufige Fragen zu Code Server

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Kann ich Code Server auf dem Raspberry Pi nutzen?** | Ja! Code Server läuft **stabil** auf Raspberry Pi 4/5, besonders mit **NVMe-SSD** oder USB-3.0-Speicher. |
| **Wie sichere ich Code Server?**          | Nutze **HTTPS, Reverse Proxy (z. B. Nginx) oder Docker-Isolation** für maximalen Schutz. |
| **Kann ich Erweiterungen installieren?**  | Ja! Alle **VS Code-Erweiterungen** sind verfügbar.                                             |
| **Kann ich Code Server mit Docker betreiben?** | Ja! Code Server lässt sich **einfach in Docker-Container** integrieren. |

---

## 📌 Nächste Schritte mit DOITPi

- **Erste Projekte**: Nutze Code Server für **Python, Node.js oder IoT-Projekte** mit DOITPi.
- **Docker-Integration**: Lerne, wie du Code Server **in Docker-Compose** einbindest.
- **Sicherheit vertiefen**: Richte **TLS und Reverse Proxy** für den sicheren Zugriff ein.

---

**🎉 Fertig!** Dein Code Server läuft – jetzt kannst du **überall und sicher** mit VS Code arbeiten. Perfekt für **Schule, Projekte oder DevOps**! 🚀

---
**🎓 Für Lehrkräfte**:

- Nutze Code Server, um **Schüler:innen eine einheitliche Entwicklungsumgebung** bereitzustellen.
- Integriere **Git und Docker** für praxisnahe DevOps-Projekte.
- Tipp: [DOITPi-Lehrmaterial](https://doitpi.de/lehrmaterial) für Unterrichtsideen.

---

**⚠️ WICHTIG**:

- **Ändere immer das Standardpasswort** nach der Installation!
- **Setze Code Server nie ungeschützt** im Internet ein – nutze **TLS und Firewall-Regeln**.

---

**🔗 Weiterführende Links**:

- [Offizielle Code Server-Dokumentation](https://coder.com/docs/code-server/guide)
- [Docker-Image für Code Server](https://docs.linuxserver.io/images/docker-code-server/)
- [Sicherheitsbest Practices für Code Server](https://coder.com/docs/tutorials/best-practices/security-best-practices)

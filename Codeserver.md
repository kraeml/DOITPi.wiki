# Code Server – VS Code im Browser für DOITPi

**Code Server** ist eine **quelloffene Software**, mit der du **Visual Studio Code (VS Code)** als **Webanwendung** nutzen kannst.

💡 **Was ist Code Server?**

- **VS Code im Browser**: Statt lokal zu installieren, läuft VS Code auf einem **Server** (z. B. Raspberry Pi oder Cloud).
- **Plattformunabhängig**: Du brauchst nur einen **Webbrowser** – egal welches Betriebssystem.

---

## 🌐 **Warum ist Code Server spannend?**

Code Server ist **praktisch für Lernumgebungen und Projekte**:

| **Vorteil**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Gleiche Entwicklungsumgebung** | Alle Nutzer:innen arbeiten mit **derselben VS Code-Umgebung**.                                |
| **Keine lokale Installation** | Nur ein **Browser** nötig – keine Abhängigkeit vom Endgerät.                                    |
| **Vollständige VS Code-Funktionen** | **Syntaxhighlighting, Erweiterungen, Terminal, Git-Integration** – alles verfügbar.        |

---

## 🔧 **Wie funktioniert Code Server?**

Code Server besteht aus **Server- und Client-Komponente**:

| **Komponente**       | **Beschreibung**                                                                                     |
|----------------------|-------------------------------------------------------------------------------------------------|
| **Server**           | Läuft als **Webserver** mit VS Code-Instanz (z. B. auf dem Raspberry Pi).                       |
| **Client**           | Wird im **Browser** geöffnet – Änderungen werden sofort am Server gespeichert.                |

💡 **Beispiel**:

- **Projektverzeichnis**: Änderungen werden direkt im **DOITPi-System** oder einem anderen Linux-Gerät gespeichert.
- **Sicherer Betrieb**: Über **SSH** oder **Docker** sicher betreiben und automatisch starten.

---

## 🎓 **Warum Code Server zu DOITPi passt**

Code Server ist **ideal für DOITPi**:

| **Zielgruppe**            | **Nutzen**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Lernende**              | **Parallel an Projekten arbeiten** – ohne lokale Installation.                                |
| **Lehrkräfte**            | **Zentrale Verwaltung** von Tools, Extensions und Einstellungen.                              |
| **DevOps/Entwickler:innen** | **CI/CD-Skripte, Container oder IoT-Steuerungen** direkt entwickeln und testen.               |

💡 **Vorteile**:

- **Keine manuelle Installation** auf dem Raspberry Pi nötig.
- **Kollaboratives Arbeiten** in Echtzeit.
- **Perfekt für DevOps-Workflows** – direkt im Browser entwickeln und testen.

---

## 🚀 **Code Server in der Praxis mit DOITPi**

### **1. Code Server installieren**

```bash
curl -fsSL https://code-server.dev/install.sh | sh
```

### **2. Code Server starten**

```bash
code-server --bind-addr 0.0.0.0:8080
```

### **3. Im Browser öffnen**

💡 **Tipp**:

- Öffne `http://<IP-Adresse-des-Raspberry-Pi>:8080` im Browser.
- **Passwort** beim ersten Start festlegen.

---

## ❓ **Häufige Fragen zu Code Server**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Kann ich Code Server auf dem Raspberry Pi nutzen?** | Ja! Code Server läuft **stabil** auf dem Raspberry Pi.                                         |
| **Wie sichere ich Code Server?**          | Nutze **HTTPS** oder **Reverse Proxy** (z. B. Nginx).                                          |
| **Kann ich Erweiterungen installieren?**  | Ja! Alle **VS Code-Erweiterungen** sind verfügbar.                                             |
| **Kann ich Code Server mit Docker betreiben?** | Ja! Code Server lässt sich **einfach in Docker-Container** integrieren.                       |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Code Server installieren](link-zu-code-server-installation)**: Code Server auf dem Raspberry Pi einrichten.
- **[Code Server und Docker](link-zu-code-server-docker)**: Code Server in Docker-Container betreiben.
- **[Code Server für Bildung](link-zu-code-server-bildung)**: Code Server in Lernumgebungen nutzen.
- **[Code Server und DevOps](link-zu-code-server-devops)**: Code Server in DevOps-Workflows integrieren.

---

**💡 Warum Code Server mit DOITPi?**

- **Flexibilität**: VS Code **überall nutzen** – nur ein Browser nötig.
- **Kollaboration**: **Gemeinsam an Projekten arbeiten** – ideal für Schulen und Teams.
- **Praktisch**: **DevOps-Workflows** direkt im Browser entwickeln und testen!

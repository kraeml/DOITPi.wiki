# Git

**Git** ist ein **Versionskontrollsystem**, das dir hilft, **Quellcode, Konfigurationsdateien oder Dokumentationen sicher zu verwalten**. Mit Git kannst du:

- **Nachvollziehen**, wer wann was geändert hat.
- **Ältere Versionen** wiederherstellen.
- **Im Team arbeiten**, ohne euch gegenseitig zu blockieren.

💡 **Warum Git?**

Stell dir vor, du arbeitest an einem **Python-Skript** auf deinem Raspberry Pi. Du testest neue Ideen, änderst mal hier, mal da – und plötzlich **funktioniert nichts mehr**. Mit Git kannst du:

- **Zu einer früheren, funktionierenden Version zurückkehren**.
- **Keine chaotischen Dateien** wie `main_final_v3.py` oder `backup_alt.py` mehr anlegen – Git erledigt das **sauber im Hintergrund**.

---

## 🔄 **Wie funktioniert Git?**

Git speichert **Schnappschüsse** deines Projekts als **Commits**:

| **Konzept**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Commits**               | Speichern den **aktuellen Stand** deines Projekts. Git merkt sich nur die **Änderungen (Diffs)** zum vorherigen Zustand. |
| **Branches (Zweige)**     | Ermöglichen das **Ausprobieren neuer Funktionen**, ohne den Hauptcode zu gefährden.             |
| **Chronik**               | Alle Commits bilden eine **Zeitlinie deiner Arbeit** – wie Checkpoints in einem Spiel.         |

💬 **Beispiel**:

```bash
# Ändere eine Datei und speichere den Stand
git add main.py
git commit -m "Neue Funktion hinzugefügt"
```

---

## 🤝 **Git und Zusammenarbeit**

Git wird oft mit **Plattformen wie GitHub, GitLab oder Gitea** kombiniert. Diese Dienste ermöglichen:

- **Zentrale Speicherung** deiner Projekte.
- **Gemeinsames Arbeiten** im Team.
- **Feedback per Pull Requests**.
- **Automatisierte Tests** (z. B. mit GitHub Actions).

💡 **Perfekt für DOITPi**:

- **Unterricht oder Makerspace**: Git hilft, Projekte **organisiert und nachvollziehbar** zu verwalten.
- **DevOps & IoT**: Git ist ein **unverzichtbares Werkzeug** für moderne Softwareentwicklung – auch auf dem Raspberry Pi.

---

## 🚀 **Git auf dem Raspberry Pi mit DOITPi**

Mit **DOITPi** hast du alles Nötige bereits an Bord:

- **Git** (vorinstalliert)
- **Python, Docker, Automatisierungstools**

### **1. Git installieren (falls nicht vorhanden)**

```bash
sudo apt update
sudo apt install git
```

### **2. Ein lokales Repository erstellen**

```bash
mkdir mein-projekt
cd mein-projekt
git init
```

### **3. Erste Änderungen speichern**

```bash
git add .
git commit -m "Erster Commit"
```

### **4. Mit einem Remote-Repository synchronisieren**

```bash
git remote add origin https://github.com/dein-benutzer/Mein-Projekt.git
git push -u origin main
```

💡 **Tipp für DOITPi-Nutzer:innen**:

- Nutze **GitLab oder Gitea** für lokale Git-Server auf deinem Raspberry Pi.
- Integriere Git in deine **CI/CD-Pipelines** (z. B. mit GitHub Actions).

---

## ❓ **Häufige Fragen zu Git**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Was ist ein Commit?**                    | Ein **Schnappschuss** deines Projekts zu einem bestimmten Zeitpunkt.                          |
| **Was ist ein Branch?**                    | Ein **Zweig**, um neue Funktionen zu testen, ohne den Hauptcode zu beeinflussen.             |
| **Kann ich Git auf dem Raspberry Pi nutzen?** | Ja! Git ist **vorinstalliert** auf DOITPi und läuft auf allen Raspberry Pi-Modellen.             |
| **Wie arbeite ich mit anderen zusammen?** | Nutze **Pull Requests** auf Plattformen wie GitHub oder GitLab.                                |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Git-Grundlagen](link-zu-git-grundlagen)**: Commits, Branches und Merge-Konflikte verstehen.
- **[GitHub/GitLab mit DOITPi](link-zu-git-remote)**: Remote-Repositories einrichten und nutzen.
- **[Git in CI/CD-Pipelines](link-zu-git-cicd)**: Automatisierte Tests und Deployments mit Git.

---
**💡 Warum Git mit DOITPi?**

- **Praktisch lernen**: Git nicht nur theoretisch, sondern **hands-on auf dem Raspberry Pi**.
- **Teamarbeit**: Ideal für **Schulprojekte, Kurse oder Makerspaces**.
- **Zukunftssicher**: Git ist ein **Kernwerkzeug** in moderner Softwareentwicklung!

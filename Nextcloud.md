# Nextcloud – Deine private Cloud für DOITPi

**Nextcloud** ist deine **persönliche Cloud** – eine **freie Alternative** zu Google Drive, Dropbox oder OneDrive.

💡 **Was ist Nextcloud?**

- **Selbstgehostet**: Deine Daten liegen **auf deinem eigenen Server oder Raspberry Pi**.
- **Vollständige Kontrolle**: **Keine fremden Server** – du bestimmst, was gespeichert und geteilt wird.
- **Webbasiert**: Nutzung im **Browser oder per App** (Desktop/Smartphone).

---

## 🌐 **Was kann Nextcloud?**

Nextcloud bietet **umfassende Cloud-Funktionen**:

| **Funktion**               | **Beschreibung**                                                                                     |
|----------------------------|-------------------------------------------------------------------------------------------------|
| **Dateiverwaltung**        | **Dateien hochladen, synchronisieren, teilen**.                                                 |
| **Kalender & Kontakte**    | **Termine und Adressen verwalten**.                                                              |
| **Kollaboration**          | **Gemeinsam an Dokumenten arbeiten**.                                                            |
| **Ende-zu-Ende-Verschlüsselung** | **Sichere Datenübertragung**.                                                                  |

---

## 🎓 **Warum Nextcloud für DOITPi?**

Nextcloud ist **ideal für DOITPi**:

| **Vorteil**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Praktisches Lernen**    | **Webserver, Datenbanken, SSL-Verschlüsselung** verstehen.                                    |
| **IoT-Integration**       | **Messdaten speichern, Geräteprotokolle teilen**.                                              |
| **Erweiterbar**           | **Apps für Aufgaben (Deck), Videokonferenzen (Talk), Notizen (Notes)**.                        |

💡 **Beispiel**:

- **Messdaten** von IoT-Geräten speichern.
- **Projektdaten** automatisch sichern.

---

## 🚀 **Nextcloud in der Praxis mit DOITPi**

### **1. Nextcloud auf dem Raspberry Pi installieren**

```bash
# Docker-Container für Nextcloud starten
docker run -d --name=nextcloud -p 8080:80 nextcloud:latest
```

### **2. Datenbank einrichten**

```bash
# MariaDB-Datenbank für Nextcloud erstellen
docker run -d --name=mariadb -e MYSQL_ROOT_PASSWORD=deinpasswort -e MYSQL_DATABASE=nextcloud -e MYSQL_USER=nextcloud -e MYSQL_PASSWORD=deinpasswort mariadb
```

### **3. Nextcloud konfigurieren**

💡 **Tipp**:

- Öffne `http://<IP-Adresse-des-Raspberry-Pi>:8080` im Browser.
- Folge dem **Installationsassistenten**.

---

## ❓ **Häufige Fragen zu Nextcloud**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Kann ich Nextcloud auf dem Raspberry Pi nutzen?** | Ja! Nextcloud läuft **stabil** auf dem Raspberry Pi.                                          |
| **Wie sichere ich meine Daten?**          | Mit **Ende-zu-Ende-Verschlüsselung** und regelmäßigen Backups.                              |
| **Kann ich Nextcloud erweitern?**          | Ja! Mit **Apps** wie Deck, Talk oder Notes.                                                      |
| **Wie richte ich SSL ein?**               | Mit **Let’s Encrypt** und Certbot.                                                              |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Nextcloud installieren](link-zu-nextcloud-installation)**: Nextcloud auf dem Raspberry Pi einrichten.
- **[Nextcloud erweitern](link-zu-nextcloud-apps)**: Apps für Aufgaben, Videokonferenzen und mehr nutzen.
- **[Nextcloud und IoT](link-zu-nextcloud-iot)**: Messdaten und Protokolle speichern.
- **[Nextcloud sichern](link-zu-nextcloud-sicherheit)**: Daten verschlüsseln und Backups erstellen.

---

**💡 Warum Nextcloud mit DOITPi?**

- **Kontrolle**: **Deine Daten** – keine fremden Server.
- **Flexibilität**: **Erweiterbar** mit Apps und IoT-Integration.
- **Praktisch**: **Ideal für Bildung, DevOps und IoT-Projekte**!

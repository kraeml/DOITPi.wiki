# Ansible

**Ansible** ist ein **schlankes, aber mächtiges Automatisierungswerkzeug**, das ursprünglich aus der **Linux- und DevOps-Welt** stammt. Die Grundidee: Statt dutzende Raspberry Pis oder Server **manuell einzurichten**, beschreibst du **einmal in einer Textdatei**, wie dein System aussehen soll – und Ansible **erledigt den Rest**.

💡 **Wie funktioniert Ansible?**

- Du schreibst **einfache YAML-Dateien** (sogenannte *Playbooks*), die den **Soll-Zustand** deines Systems definieren.
- Ansible verbindet sich per **SSH** mit den Zielsystemen und stellt sicher, dass der gewünschte Zustand erreicht wird.
- **Keine Agenten nötig**: Ansible arbeitet **agentenlos** – es muss keine zusätzliche Software auf den Zielsystemen installiert werden.

---

## 🔧 **Wofür wird Ansible genutzt?**

Mit Ansible kannst du **automatisieren**:

| **Aufgabe**                     | **Beispiel**                                                                                     |
|---------------------------------|---------------------------------------------------------------------------------------------------|
| **Pakete installieren**         | `apt:`-Module für Debian/Ubuntu oder `dnf:` für Fedora.                                           |
| **Dienste verwalten**          | Starten, Stoppen oder Aktivieren von Diensten wie `nginx` oder `docker`.                          |
| **Konfigurationsdateien verwalten** | Dateien anlegen, ändern oder löschen (z. B. `/etc/nginx/nginx.conf`).                          |
| **Benutzer und Gruppen verwalten** | Benutzer anlegen, Rechte verwalten oder SSH-Schlüssel hinterlegen.                              |
| **Netzwerkeinstellungen**      | IP-Adressen, Firewall-Regeln oder Hostnamen konfigurieren.                                       |

---

## 🎯 **Warum ist Ansible perfekt für DOITPi?**

Ansible passt ideal zu DOITPi, weil es **Automatisierung einfach und zugänglich** macht:

- **Klassenraum-Szenario**:
  Stell dir vor, du hast **20 Raspberry Pis** in deinem Kursraum. Statt jeden Pi einzeln per Hand einzurichten, erstellst du **ein Ansible-Playbook** – und in wenigen Minuten laufen **alle Geräte identisch**:
  - Docker installiert
  - Dienste gestartet
  - Benutzer angelegt
  - Netzwerk sauber konfiguriert

- **Wiederholbarkeit**:
  Einmal definiert, kannst du das Playbook **beliebig oft ausführen** – perfekt für Workshops, Kurse oder Projekte.

- **Konsistenz**:
  Alle Systeme sind **identisch konfiguriert** – keine manuellen Fehler oder Abweichungen.

- **Einfacher Einstieg**:
  YAML ist **einfach zu lesen und zu schreiben** – ideal für Lernende und Lehrkräfte.

---

## 📝 **Ein einfaches Ansible-Playbook-Beispiel**

Hier ist ein **Beispiel-Playbook**, das auf allen Raspberry Pis **Docker installiert** und einen Benutzer anlegt:

```yaml
---
- name: Raspberry Pi Grundkonfiguration
  hosts: all
  become: yes

  tasks:
    - name: Docker installieren
      apt:
        name: docker.io
        state: present
        update_cache: yes

    - name: Benutzer "doitpi" anlegen
      user:
        name: doitpi
        shell: /bin/bash
        groups: docker
        append: yes
```

### **Wie führe ich das Playbook aus?**

1. Speichere das Playbook als `raspberry_setup.yml`.
2. Führe es mit folgendem Befehl aus:

   ```bash
   ansible-playbook -i <IP-Adressen-der-Pis> raspberry_setup.yml
   ```

💡 **Tipp für DOITPi-Nutzer:innen**:

- Nutze **Inventardateien**, um mehrere Raspberry Pis gleichzeitig zu verwalten.
- Teste Playbooks zuerst mit `--check`, um Änderungen zu simulieren:

  ```bash
  ansible-playbook --check -i <IP-Adressen> raspberry_setup.yml
  ```

---

## 🚀 **Erste Schritte mit Ansible**

### **1. Ansible installieren**

- Auf deinem **Steuerrechner** (z. B. Laptop oder Server):

  ```bash
  sudo apt update
  sudo apt install ansible
  ```

### **2. SSH-Zugriff einrichten**

- Stelle sicher, dass du dich **per SSH** mit deinen Raspberry Pis verbinden kannst:

  ```bash
  ssh pi@<IP-Adresse-des-Pi>
  ```

### **3. Inventar erstellen**

- Erstelle eine Datei `inventory.ini` mit den IP-Adressen deiner Pis:

  ```ini
  [raspberrypis]
  192.168.1.10
  192.168.1.11
  192.168.1.12
  ```

### **4. Playbook ausführen**

- Führe dein Playbook mit dem Inventar aus:

  ```bash
  ansible-playbook -i inventory.ini raspberry_setup.yml
  ```

---

## ❓ **Häufige Fragen**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Brauche ich Root-Rechte?**               | Ja, für die meisten Aufgaben (z. B. Paketinstallation) benötigst du `sudo`-Rechte.              |
| **Kann ich Ansible auf Windows nutzen?**    | Ja, aber es wird **WSL (Windows Subsystem for Linux)** oder ein Linux-Server empfohlen.         |
| **Wie verwalte ich mehrere Geräte?**       | Nutze **Inventardateien** oder **Gruppen** in Ansible.                                          |
| **Was ist der Unterschied zu Puppet/Chef?** | Ansible ist **agentenlos** und nutzt YAML, während Puppet/Chef Agenten benötigen.              |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Ansible-Dokumentation](https://docs.ansible.com/)**: Offizielle Anleitung für Fortgeschrittene.
- **[DOITPi und Ansible](link-zu-doitpi-ansible)**: Wie du Ansible in DOITPi-Projekten einsetzt.
- **[Playbook-Beispiele](link-zu-playbook-beispielen)**: Praktische Beispiele für IoT und DevOps.

---

**💡 Warum Ansible für DOITPi?**

- **Einfachheit**: Keine Agenten, keine komplexe Infrastruktur – nur YAML und SSH.
- **Skalierbarkeit**: Egal ob 1 oder 100 Raspberry Pis – Ansible hält alles konsistent.
- **Lernfreundlich**: Perfekt, um **DevOps-Grundlagen** und **Automatisierung** zu vermitteln!

# Testinfra – Infrastruktur testen wie Software

**Testinfra** ist ein **Python-basiertes Testwerkzeug**, um **Serverumgebungen automatisiert zu prüfen** – ähnlich wie `pytest` für Programmcode.

💡 **Was ist Testinfra?**

- **Automatisierte Tests**: **Infrastruktur prüfen** wie Software.
- **Python-basiert**: **Flexibel und einfach** mit `pytest` integrierbar.
- **SSH/Docker-Anbindung**: **Prüft Pakete, Dienste, Dateien, Ports**.

---

## 🔧 **Wie funktioniert Testinfra?**

Testinfra prüft **Serverumgebungen** mit Python-Skripten:

| **Prüfung**               | **Beispiel**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Pakete installiert?**   | `host.package("nginx").is_installed`                                                            |
| **Dienste laufen?**       | `host.service("nginx").is_running`                                                             |
| **Dateien vorhanden?**    | `host.file("/etc/nginx/nginx.conf").exists`                                                     |
| **Ports offen?**          | `host.socket("tcp://80").is_listening`                                                          |

💡 **Beispiel-Test**:

```python
def test_nginx_is_running_and_enabled(host):
    nginx = host.service("nginx")
    assert nginx.is_running
    assert nginx.is_enabled
```

---

## 🎓 **Warum ist Testinfra für DOITPi spannend?**

Testinfra ist **ideal für DOITPi**:

| **Zielgruppe**            | **Nutzen**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Lehrkräfte**            | **Automatisierte Überprüfung** von Labor-Setups.                                               |
| **Lernende**              | **Sicherstellen**, dass alle Pakete und Dienste korrekt installiert sind.                     |
| **Entwickler:innen**      | **Reproduzierbare Tests** für DevOps- und IoT-Setups.                                          |

💡 **Anwendungsfälle**:

- **Pakete und Dienste** prüfen.
- **Netzwerkeinstellungen** validieren.
- **IoT-Geräte** korrekt verbunden.

---

## 🚀 **Testinfra in der Praxis mit DOITPi**

### **1. Testinfra installieren**

```bash
# Testinfra mit pip installieren
pip install testinfra pytest
```

### **2. Test schreiben**

💡 **Beispiel**:

```python
# test_nginx.py
def test_nginx_running(host):
    assert host.service("nginx").is_running
```

### **3. Test ausführen**

```bash
# Test mit pytest ausführen
pytest test_nginx.py --hosts=user@raspberrypi.local
```

---

## ❓ **Häufige Fragen zu Testinfra**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Kann ich Testinfra mit Ansible kombinieren?** | Ja! **Automatisierte Tests** nach dem Deployment.                                            |
| **Kann ich Testinfra für Docker nutzen?** | Ja! **Prüft Container** wie lokale Server.                                                      |
| **Kann ich Testinfra auf dem Raspberry Pi nutzen?** | Ja! **Läuft stabil** auf Linux-Systemen.                                                      |
| **Wie schreibe ich Tests für DOITPi?** | Mit **Python-Skripten** und `pytest`.                                                          |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Testinfra installieren](link-zu-testinfra-installation)**: Testinfra für Infrastrukturtests einrichten.
- **[Tests schreiben](link-zu-testinfra-tests)**: Infrastruktur prüfen.
- **[Testinfra und Ansible](link-zu-testinfra-ansible)**: Automatisierte Tests nach dem Deployment.
- **[Testinfra im Unterricht](link-zu-testinfra-unterricht)**: Infrastrukturtests vermitteln.

---

**💡 Warum Testinfra mit DOITPi?**

- **Automatisierung**: **Reproduzierbare Tests** für Infrastruktur.
- **Sicherheit**: **Keine manuellen Überprüfungen** – alles automatisiert.
- **Praktisch**: **Ideal für DevOps, IoT und Bildung**!

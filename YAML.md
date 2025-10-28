# YAML – Die menschenfreundliche Konfigurationssprache

**YAML** (*YAML Ain’t Markup Language*) ist eine **einfache, lesbare Datenbeschreibungssprache**. Im Gegensatz zu Markup-Sprachen wie **HTML oder XML** setzt YAML auf **Klartext und Einrückungen** – ohne überflüssigen Ballast.

💡 **Warum YAML?**

- **Lesbar**: Keine spitzen Klammern, nur **Einrückungen** und **Doppelpunkt-Notation**.
- **Einfach**: Konfigurationen sind **ohne Editor-Unterstützung** verständlich.
- **Flexibel**: Wird von **Docker, Ansible, Kubernetes und GitHub Actions** unterstützt.

---

## 📜 **Wie funktioniert YAML?**

YAML beschreibt **Konfigurationen in Klartextform**:

| **Feature**               | **Beschreibung**                                                                                     |
|---------------------------|-------------------------------------------------------------------------------------------------|
| **Einrückungen**          | Struktur wird durch **Leerzeichen** definiert.                                                  |
| **Doppelpunkt-Notation**  | Schlüssel-Wert-Paare werden mit **`:`** getrennt.                                              |
| **Listen**                | Elemente werden mit **`-`** aufgelistet.                                                         |

💬 **Beispiel**:

```yaml
projekt: DOITPi
beschreibung: "Open-Source-Plattform für DevOps und IoT auf dem Raspberry Pi"
module:
  - name: Webserver
    dienst: nginx
  - name: Build-System
    dienst: GitHub Actions
  - name: Monitoring
    dienst: Prometheus
netzwerk:
  ip: 192.168.1.42
  ssh: true
```

---

## 🛠 **YAML in der Praxis**

YAML wird von **vielen modernen Tools** unterstützt:

| **Tool**               | **Verwendung**                                                                                     |
|-------------------------|-------------------------------------------------------------------------------------------------|
| **Docker Compose**      | Definition von **Containern** und Netzwerken.                                                   |
| **Ansible**             | Automatisierung von **Konfigurationen** und Deployments.                                       |
| **Kubernetes**          | Beschreibung von **Deployments** und Services.                                                 |
| **GitHub Actions**      | Definition von **CI/CD-Workflows**.                                                              |

---

## 🎓 **YAML mit DOITPi**

YAML ist **ideal für DOITPi**, weil es:

- **Lesbare Konfigurationen** für **Raspberry Pi-Projekte** ermöglicht.
- **Versionierbar** ist – perfekt für **Git und DevOps-Workflows**.
- **Automatisierung** unterstützt (z. B. mit **Docker Compose** oder **Ansible**).

💬 **Beispiel für DOITPi**:

```yaml
# Docker Compose-Beispiel für DOITPi
version: '3.8'
services:
  web:
    image: nginx
    ports:
      - "80:80"
  db:
    image: postgres
    environment:
      POSTGRES_PASSWORD: example
```

---

## 🚀 **YAML-Tipps für DOITPi-Projekte**

### **1. Einrückungen beachten**

- **2 Leerzeichen** pro Einrückungsebene.
- **Keine Tabs** verwenden.

### **2. Kommentare nutzen**

```yaml
# Dies ist ein Kommentar
projekt: DOITPi  # Projektname
```

### **3. YAML validieren**

- Nutze **Online-Tools** wie [YAML Lint](https://www.yamllint.com/).

---

## ❓ **Häufige Fragen zu YAML**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Was bedeutet YAML?**                    | **YAML Ain’t Markup Language** – eine Datenbeschreibungssprache.                              |
| **Kann ich YAML für Docker nutzen?**       | Ja! **Docker Compose** nutzt YAML für Konfigurationen.                                         |
| **Wie schreibe ich Listen in YAML?**      | Mit **`-`** (z. B. `- element1`).                                                              |
| **Kann ich YAML in GitHub Actions nutzen?** | Ja! **GitHub Actions** nutzt YAML für Workflow-Definitionen.                                   |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[YAML-Grundlagen](link-zu-yaml-grundlagen)**: Syntax und Struktur verstehen.
- **[Docker Compose mit YAML](link-zu-docker-compose)**: Container mit YAML definieren.
- **[Ansible mit YAML](link-zu-ansible)**: Automatisierung mit YAML-Konfigurationen.
- **[GitHub Actions mit YAML](link-zu-github-actions)**: CI/CD-Workflows mit YAML erstellen.

---

**💡 Warum YAML mit DOITPi?**

- **Einfachheit**: YAML ist **lesbar und verständlich** – ideal für Einsteiger:innen.
- **Flexibilität**: Von **Docker** bis **Kubernetes** – YAML wird überall unterstützt.
- **Zukunftssicher**: YAML ist der **Standard** für moderne DevOps- und IoT-Projekte!

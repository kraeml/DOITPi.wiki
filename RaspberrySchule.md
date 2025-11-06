# 🚀 Raspberry Pi im Schulunterricht 2025 – Der **praxiserprobte** Leitfaden für Lehrkräfte

*Von der Hardware-Auswahl bis zum fertigen Unterrichtsprojekt: So setzen Sie den Raspberry Pi **erfolgreich, kostengünstig und stabil** im MINT-Unterricht ein.*

---

## **📌 Einleitung: Warum Raspberry Pi?**

Der Raspberry Pi ist **mehr als ein Mini-Computer** – er ist ein **pädagogisches Schweizer Taschenmesser** für digitale Bildung. Ob Informatik, Physik, Technik oder Biologie: Der Pi ermöglicht **praktische, fächerübergreifende Projekte** zu minimalen Kosten. Doch viele Schulen scheitern an:

- **Technischen Hürden** (Netzwerk, Strom, Wartung)
- **Hohem Zeitaufwand** für Einrichtung und Fehlerbehebung
- **Fehlenden didaktischen Konzepten**

**Dieser Leitfaden zeigt Ihnen:**

✅ **Wie Sie mit minimalem Budget** (ab **1.500 € für 30 Geräte**) starten

✅ **Stabile technische Lösungen** (DOITPi, Auto-Hotspot, Docker)

✅ **Fertige Projektideen** für Altersstufen 5. Klasse bis Oberstufe

✅ **Pädagogische Tipps** für selbstgesteuertes Lernen (LiaScript, pib.rocks)

---

## 💻 Hardware & Budget: Was Sie **wirklich** brauchen

### Raspberry-Pi-Modelle im Vergleich (2025)**

| **Modell**          | **Preis (€)** | **Einsatzzweck**               | **Vorteile**                          | **Nachteile**                     |
|---------------------|---------------|---------------------------------|---------------------------------------|------------------------------------|
| **Raspberry Pi 5**  | 60–80         | Zukunftssicher, High-End       | 2x schneller als Pi 4, USB 3.0, PCIe | Kühlung nötig, teurer            |
| **Raspberry Pi 4**  | 35–50         | **Standard für Schulen**        | Bewährt, günstig, 4K-Unterstützung  | Langsamer als Pi 5               |
| **Pi Zero 2 W**     | 15–25         | Mobile Projekte, IoT            | Extrem günstig, kompakt              | Geringe Leistung, kein Gigabit-LAN|

**💡 Empfehlung:**

- **Klassensatz (30 Geräte):** **Raspberry Pi 4** (optimaler Kompromiss aus Preis/Leistung)
- **Ansprechende Projekte (KI, Robotik):** **Raspberry Pi 5** (nur für Oberstufe/Leistungskurse)
- **Mobile Experimente (Sensoren, IoT):** **Pi Zero 2 W** (z. B. für Wetterstationen)

### Kosten sparen: Clevere Lösungen für Schulen

| **Lösung**               | **Kosten (30 Geräte)** | **Vorteile**                          | **Nachteile**                     |
|--------------------------|-------------------------|---------------------------------------|------------------------------------|
| **Headless-Betrieb**     | 1.800–3.000 €           | Nutzt bestehende Schul-Laptops/Tablets | Kein direkter Bildschirmzugang    |
| **Sponsoring**           | 0–1.500 €               | Kostenlose Hardware (z. B. von [Raspberry Pi Foundation](https://www.raspberrypi.org/education/)) | Antragsaufwand |
| **Mengenrabatte**        | –10 % auf Listenpreis   | Günstiger bei Händlern wie [Adafruit](https://www.adafruit.com/) | Mindestabnahme nötig |

**⚠️ Wichtig:**

- **DOITPi** liefert **vorkonfigurierte Images** – Sie sparen **Stunden** bei der Einrichtung!
- **pib.rocks** bietet **kostengünstige Robotik-Kits** mit 3D-druckbaren Teilen.

---

## ⚡ 2. Technik: Stabiler Betrieb ohne IT-Stress

### Netzwerk einrichten – so klappt’s

**Schritt-für-Schritt-Anleitung für ein mobiles Klassenzimmer-Netzwerk:**

1. **Raspberry Pi als Router konfigurieren** (mit `dnsmasq` für DHCP/DNS):

   ```bash
   sudo apt install dnsmasq hostapd
   sudo systemctl enable dnsmasq hostapd
   ```

2. **LTE-Modem anschließen** (z. B. **Quectel EC25** über USB).
3. **WPA3-Verschlüsselung aktivieren** (Beispiel-Konfiguration in `/etc/hostapd/hostapd.conf`).
4. **Auto-Hotspot einrichten** (falls kein Schul-WLAN verfügbar):

   ```bash
   sudo apt install doitpi-autohotspot
   ```

**💡 DOITPi-Vorteil:**

- **Vorkonfiguriertes Image** mit **Auto-Hotspot** – der Pi wird **automatisch zum Access Point**, wenn kein WLAN verfügbar ist.
- **Docker-Unterstützung** für einfache Software-Verwaltung.

### Stromversorgung & Wartung

| **Problem**               | **Lösung**                                  | **Kosten**          |
|---------------------------|--------------------------------------------|---------------------|
| Stromausfall              | **UPS-HAT** (z. B. Waveshare UPS HAT E)     | ~25 €/Stück         |
| Datenverlust              | **Automatische Backups** mit `rsync`       | 0 € (Open Source)   |
| Wartungsaufwand           | **DOITPi-Wartungsskript (geplant)** (tägliche Checks) | 0 €                 |

---

## 🎓 Pädagogik: Projektideen

### Klasse 5–7: **Einfache Experimente

| **Projekt**          | **Tool**               | **Fächer**          | **Hardware**                     |
|----------------------|------------------------|---------------------|----------------------------------|
| **Ampelschaltung**   | Scratch/Blockly        | Informatik, Physik  | Calliope Mini + Raspberry Pi    |
| **Wetterstation**    | Python (Sense HAT)     | Mathe, Biologie     | Raspberry Pi + Sense HAT        |

**💡 Tipp für Lehrkräfte:**

- **LiaScript** ermöglicht **interaktive Tutorials** mit Quizzen und Code-Beispielen.
- **pib.rocks** bietet **Baupläne für Roboter**, die auch jüngere Schüler:innen zusammenbauen können.

### Sekundarstufe (Klasse 8–13): Ansprechende Projekte

| **Projekt**               | **Tool**               | **Fächer**          | **Hardware**                     |
|---------------------------|------------------------|---------------------|----------------------------------|
| **Autonomer Roboter**     | ROS2 (C++)             | Informatik, Technik | Raspberry Pi + Robotik-Kit      |
| **Smart Garden**          | Python (Sensoren)      | Biologie, Mathe     | Raspberry Pi + Sensoren         |

**🎓 DOITPi für Fortgeschrittene:**

- **ROS2 & Node-RED vorinstalliert** – ideal für **Robotik und IoT**.
- **Docker-Unterstützung** für komplexe Anwendungen (z. B. KI-Modelle).

---

## 📚 Selbstgesteuertes Lernen mit LiaScript & DOITPi

### LiaScript: Interaktive Kurse erstellen

- **Live-Editor:** [liascript.github.io/LiveEditor](https://liascript.github.io/LiveEditor)
- **Beispielprojekt:** „LED mit Python steuern“
- **Vorteile:**
  - **Multimedial** (Videos, Quizze, Code-Blöcke)
  - **Barrierefrei** (Sprachausgabe)
  - **Offline nutzbar**

### 4.2 DOITPi: Sofort loslegen

- **Vorkonfiguriertes Image** mit:
  - **Node-RED** (IoT & Automatisierung)
  - **ROS2** (Robotik)
  - **Docker** (Container für Projekte)
- **Auto-Hotspot** für **plug-and-play-Betrieb**

---

## 🤝 Community & Support: Wo Sie Hilfe finden

| **Ressource**               | **Link**                          | **Nutzen**                          |
|-----------------------------|-----------------------------------|-------------------------------------|
| **DOITPi-Community**        | [GitHub](https://github.com/kraeml/DOITPi) | Technik, DevOps, IoT              |
| **pib.rocks**               | [pib.rocks](https://pib.rocks)   | Robotik, 3D-Druck, KI              |
| **LinuxEssentialsPages**    | [Codeberg](https://kraeml.codeberg.page/LinuxEssentialsPages/) | Linux-Grundlagen für Schulen |
| **Raspberry Pi Foundation** | [Education](https://www.raspberrypi.org/education/) | Kostenlose Lehrpläne |

**💡 Tipp:**

- **Eltern als Tech-Paten** gewinnen – viele haben IT-Kenntnisse!
- **Lokale Maker-Spaces** kooperieren (z. B. für Workshops).

---

## 🎉 Fazit: Raspberry Pi erfolgreich einsetzen

Mit den richtigen Tools (**DOITPi, pib.rocks, LiaScript**) und einer **klaren Struktur** lässt sich der Raspberry Pi **problemlos im Unterricht integrieren** – **kostengünstig, stabil und pädagogisch wertvoll**.

**📌 Ihre nächsten Schritte:**

1. **Hardware besorgen** (Pi 4 oder 5, ggf. Sponsoring).
2. **DOITPi-Image flashen** (fertige Lösung für Technik & DevOps).
3. **Projekt auswählen** (z. B. Smart Garden oder pib-Roboter).
4. **Community nutzen** (GitHub, Discord, Maker-Spaces).

---

## 📎 Anhang ToDO

- [Glossar (IoT, ROS2, Docker, etc.)](#)
- [FAQ (Häufige Probleme & Lösungen)](#)
- [Kontaktliste (Support, Sponsoring, Workshops)](#)

---

## 🔗 Quellen & Weiterführendes

- [DOITPi GitHub](https://github.com/kraeml/DOITPi)
- [pib.rocks](https://pib.rocks)
- [LinuxEssentialsPages](https://kraeml.codeberg.page/LinuxEssentialsPages/)

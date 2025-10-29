# Netzwerk & Sicherheit mit dem Raspberry Pi

Der **Raspberry Pi** ist ein **leistungsfähiger Mini-Computer** – ideal für **Server, IoT und Automatisierung**. Für **sichere und zuverlässige Projekte** brauchst du **Grundwissen zu Netzwerken und Sicherheit**.

---

## 🌐 **LAN und WLAN – Verbindung ins Netz**

Der Raspberry Pi verbindet sich **per LAN oder WLAN** mit dem Netzwerk:

| **Technologie**       | **Vorteile**                                                                                     |
|-----------------------|-------------------------------------------------------------------------------------------------|
| **LAN**               | **Schnell, stabil, sicher** – ideal für Server und stationäre Projekte.                       |
| **WLAN**              | **Flexibel** – perfekt für mobile Sensorprojekte.                                               |

💡 **WLAN einrichten**:

- Konfiguration in `/etc/wpa_supplicant/wpa_supplicant.conf`:

  ```ini
  network={
      ssid="Dein-WLAN-Name"
      psk="Dein-WLAN-Passwort"
  }
  ```

---

## 🔒 **VPN und Proxy – Schutz nach außen**

| **Technologie**       | **Zweck**                                                                                     |
|-----------------------|---------------------------------------------------------------------------------------------|
| **VPN**               | **Verschlüsselt** die Internetverbindung – sicherer Zugriff auf dein Netzwerk.             |
| **Proxy**             | **Filtert, anonymisiert oder cached** Anfragen – oft in Schulnetzwerken genutzt.           |

💡 **Unterschied**:

- **VPN** = Sichere Verbindung von A nach B.
- **Proxy** = „Zwischenstation“ für Kontrolle und Umleitung.

---

## 🛡️ **Firewall (UFW) – Dein digitaler Türsteher**

Eine **Firewall** (z. B. **UFW**) schützt deinen Raspberry Pi vor ungewollten Zugriffen:

💡 **Beispiel**:

```bash
# UFW installieren und SSH erlauben
sudo apt install ufw
sudo ufw allow ssh
sudo ufw enable
```

---

## 🔄 **Reverse Proxy – Zugangstor für Webdienste**

Ein **Reverse Proxy** (z. B. **Nginx, Traefik**) leitet Anfragen an die richtigen Dienste weiter:

| **Funktion**               | **Beispiel**                                                                                     |
|-----------------------------|-------------------------------------------------------------------------------------------------|
| **Anfragen umleiten**      | `https://meinpi.local/api` → Port 8000                                                        |
| **SSL-Zertifikate verwalten** | Automatische Verschlüsselung für alle Dienste.                                               |

---

## 🔐 **Let’s Encrypt – Sichere Verbindungen kostenlos**

**Let’s Encrypt** bietet **kostenlose SSL-Zertifikate** für verschlüsselte HTTPS-Verbindungen:

💡 **Einrichtung mit Certbot**:

```bash
# Certbot installieren und Zertifikat erstellen
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx
```

---

## ❓ **Häufige Fragen zu Netzwerk & Sicherheit**

| **Frage**                                  | **Antwort**                                                                                     |
|--------------------------------------------|-------------------------------------------------------------------------------------------------|
| **Wie richte ich WLAN auf dem Raspberry Pi ein?** | Über `/etc/wpa_supplicant/wpa_supplicant.conf`.                                                |
| **Was ist der Unterschied zwischen VPN und Proxy?** | **VPN** verschlüsselt, **Proxy** filtert/leitet um.                                          |
| **Wie aktiviere ich die Firewall?**       | Mit `sudo ufw enable`.                                                                        |
| **Wie richte ich einen Reverse Proxy ein?** | Mit **Nginx** oder **Traefik** – z. B. für Port-Weiterleitung.                                  |

---

## 📌 **Nächste Schritte mit DOITPi**

- **[Netzwerk einrichten](link-zu-netzwerk)**: LAN/WLAN für den Raspberry Pi konfigurieren.
- **[Firewall aktivieren](link-zu-firewall)**: UFW für mehr Sicherheit einrichten.
- **[Reverse Proxy nutzen](link-zu-reverse-proxy)**: Webdienste mit Nginx/Traefik verwalten.
- **[SSL-Zertifikate einrichten](link-zu-ssl)**: HTTPS mit Let’s Encrypt absichern.

---

**💡 Warum Netzwerk & Sicherheit mit DOITPi?**

- **Sicherheit**: **Schutz** vor ungewollten Zugriffen.
- **Flexibilität**: **LAN/WLAN/VPN** für jedes Projekt.
- **Praktisch**: **Reverse Proxy & SSL** für professionelle Webdienste!

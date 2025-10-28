### Netzwerk & Sicherheit mit dem Raspberry Pi

Der Raspberry Pi ist ein leistungsfähiger Mini-Computer, der sich perfekt für eigene Server, IoT- und Automatisierungsprojekte eignet. Damit er sicher und zuverlässig arbeitet, brauchst du ein Grundverständnis von Netzwerken und Sicherheitsmechanismen.  

***

### LAN und WLAN – wie dein Pi ins Netz kommt

Ein lokales Netzwerk (LAN) verbindet Computer, Router und andere Geräte innerhalb eines Hauses oder Labors. Der Raspberry Pi kann über ein Ethernet-Kabel („LAN“) oder kabellos („WLAN“) verbunden werden.

- **LAN** ist schnell, stabil und sicher – ideal für stationäre Projekte oder Server.  
- **WLAN** bietet Flexibilität, z. B. für mobile Sensorprojekte oder wenn kein Netzwerkkabel verlegt werden kann.

Die WLAN-Einrichtung erfolgt auf dem Pi meist über die Datei  
`/etc/wpa_supplicant/wpa_supplicant.conf`, in der du SSID und Passwort deines WLANs einträgst. Danach verbindet sich dein Pi automatisch.

***

### VPN und Proxy – Schutz nach außen

Ein **VPN** („Virtual Private Network“) verschlüsselt deine komplette Internetverbindung und leitet sie über einen sicheren Server. Damit schützt du Daten vor Mitlesern, etwa in öffentlichen WLANs, oder greifst von unterwegs sicher auf dein Heimnetz zu.

Ein **Proxy** hingegen ist ein Vermittler zwischen deinem Gerät und dem Internet. Er kann Zugriffe filtern, anonymisieren oder cachen. In Schulnetzwerken wird er oft genutzt, um Inhalte zu kontrollieren oder Bandbreite zu sparen.

Kurz gesagt:
- VPN = sichere Verbindung von A nach B.  
- Proxy = „Zwischenstation“, die Anfragen kontrolliert oder umleitet.

***

### Firewall (z. B. UFW) – dein digitaler Türsteher

Eine **Firewall** überwacht den Datenverkehr und entscheidet, welche Verbindungen erlaubt oder blockiert werden.  
Unter Linux ist **UFW** („Uncomplicated Firewall“) ein einfaches, aber mächtiges Werkzeug.

Beispiel:

```bash
sudo apt install ufw
sudo ufw allow ssh
sudo ufw enable
```

Damit lässt du nur SSH-Verbindungen zu und blockierst alles andere. So verhinderst du ungewollte Zugriffe auf deinen Pi – eine unverzichtbare Maßnahme, vor allem bei Diensten, die über das Internet erreichbar sind.

***

### Reverse Proxy – Zugangstor für Webdienste

Ein **Reverse Proxy** sitzt vor einem oder mehreren Webdiensten. Er nimmt alle Anfragen entgegen und leitet sie intern an die richtigen Server weiter. Beliebte Tools sind **Nginx** oder **Traefik**.  
Das ist besonders praktisch, wenn du mehrere Webanwendungen auf einem Pi betreibst. Du kannst damit z. B. festlegen:

- `https://meinpi.local/api` → leitet an Port 8000  
- `https://meinpi.local/admin` → leitet an Port 8080

Gleichzeitig kann der Reverse Proxy SSL-Zertifikate verwalten, Anfragen zwischenspeichern und den Server entlasten.

***

### Let’s Encrypt – sichere Verbindungen kostenlos

Für Webdienste brauchst du **SSL-Zertifikate**, damit Daten verschlüsselt übertragen werden (erkennbar an „https://“).  
**Let’s Encrypt** ist eine Initiative, die kostenlos gültige Zertifikate ausstellt.  
Die Einrichtung erfolgt meist automatisiert mit dem Tool **Certbot**:

```bash
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx
```

Certbot sorgt dafür, dass dein Raspberry Pi zuverlässig verschlüsselte HTTPS-Verbindungen anbietet – ganz ohne manuelles Erneuern der Zertifikate.

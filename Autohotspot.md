# **📶 Automatischer Hotspot für Ihren Raspberry Pi**

**Kein WLAN? Kein Problem!** 🚀

DOITPi richtet einen **automatischen Hotspot** ein, der sich **selbstständig aktiviert**, wenn Ihr Raspberry Pi **keine bestehende WLAN-Verbindung** findet. So haben Sie **immer Zugriff** auf Ihr Gerät – ob im Labor, unterwegs oder im Home-Office.

---

## ⚙️ Wie funktioniert’s?

1. **Automatische Umschaltung:**
   - Der Raspberry Pi prüft alle **60 Sekunden**, ob eine **aktive WLAN-Verbindung** besteht.
   - **Falls nein:** Aktiviert sich der Hotspot mit den folgenden Daten:
     - **SSID:** `AP_<Ihr-Hostname>` (z. B. `AP_rpi4`)
     - **Passwort:** `123456789`
   - **Falls ja:** Deaktiviert den Hotspot und nutzt die bestehende Verbindung.

2. **Technische Details:**
   - **Netzwerkmanager (NetworkManager):** Verwaltet die Umschaltung zwischen Client- und Hotspot-Modus.
   - **IP-Forwarding:** Aktiviert, um Geräte im Hotspot mit dem Internet zu verbinden (falls der Raspberry Pi selbst eine Verbindung hat).
   - **Systemd-Timer:** Führt das Skript **regelmäßig im Hintergrund** aus – ohne manuelles Eingreifen.

3. **Logdateien für Fehlersuche:**
   - Fehler werden in **`/var/log/autohotspot.error`** protokolliert.

---

## **✅ Wann ist das nützlich?**

✅ **Kein WLAN verfügbar?** Der Hotspot springt ein – ideal für **unterwegs oder temporäre Setups**.

✅ **Headless-Betrieb:** Zugriff auf den Raspberry Pi **ohne Monitor oder Ethernet** – einfach per Smartphone/Laptop verbinden.

✅ **Bildung & Workshops:** Teilnehmer:innen können sich **sofort verbinden**, ohne komplizierte Netzwerkeinstellungen.

---

## **⚠️ Hinweise zur Sicherheit**

⚠️ **Standardpasswort:**  

   Das Passwort (`123456789`) ist **einfach gehalten**, um den Einstieg zu erleichtern.

   **Empfehlung für Produktivumgebungen:**

   Ändern Sie das Passwort im Playbook (`hotspot_password`) oder nutzen Sie **stärkere Verschlüsselung** (z. B. WPA3).

⚠️ **Hotspot-Reichweite:**  

   Die Reichweite hängt von der **WLAN-Hardware** Ihres Raspberry Pi ab (z. B. Raspberry Pi 4 mit interner WLAN-Karte: ~10–15 Meter).

---

## **🔧 Anpassungsmöglichkeiten**

Sie können die Einstellungen **einfach im Playbook ändern**:

- **SSID/Passwort:** `hotspot_ssid` und `hotspot_password` anpassen.
- **Schnittstelle:** Standardmäßig `wlan0` – bei USB-WLAN-Adaptern z. B. auf `wlan1` ändern.
- **Prüfintervall:** Timer-Intervall in `/etc/systemd/system/autohotspot.timer` anpassen (z. B. `OnUnitActiveSec=30` für 30-Sekunden-Checks).

---

## **💡 Tipp: Hotspot manuell testen**

```bash
# Hotspot manuell aktivieren
nmcli con up AutoHotspot

# Logs live anzeigen
journalctl -u autohotspot.service -f
```

---

## **🎯 Fazit**

Mit DOITPi haben Sie **immer ein Fallback**, wenn das WLAN fehlt – **automatisch, zuverlässig und ohne manuelle Konfiguration**. Perfekt für **Prototyping, Bildung oder mobile Einsätze**! 🚀

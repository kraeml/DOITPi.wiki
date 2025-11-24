# 🔑 SSH-Schlüssel mit `ssh-keygen` live generieren & nutzen

- **Ziel:** Ein **sicheres SSH-Schlüsselpaar** generieren, auf einem Server hinterlegen und für passwortlose Anmeldung nutzen.
- **Zielgruppe:** Entwickler:innen, Sysadmins, Einsteiger:innen.
- **Motivation:** In **10 Minuten** lernst du, wie du **sicher und passwortfrei** auf Server zugreifst – wie ein Profi!

---

## ⚠️ WICHTIGE HINWEISE

- **Sicherheit:** Nutze **mindestens 2048 Bit** (empfohlen **4096 Bit**, aktuell ca. 3072 oder 4096 Bit empfohlen für RSA)
- **Ed25519** ist moderner, sicherer und performanter; bevorzugt empfohlen für neue Schlüssel.
- **Schlüssel schützen:** Der **private Schlüssel** darf **niemals** den Rechner verlassen!
- **Passphrase:** Immer eine **starke Passphrase** für den privaten Schlüssel setzen.
  - Empfehlungen:
    - Nutze immer eine starke Passphrase zum Schutz des privaten Schlüssels
    - Bei Ed25519 kann eine stärkere Passphrase leichter genutzt werden, da Algorithmus resistenter und kleiner Schlüssel

💡 **Tipp für Lehrkräfte:**
> Zeige den Unterschied zwischen **Passwort-Authentifizierung** und **Schlüssel-Authentifizierung**. Erkläre, warum Schlüssel **sicherer** sind!

---

## SSH-Schlüsselpaar generieren

### Schritt 1: Schlüssel generieren

```bash
ssh-keygen -t ed25519 -C "dein_name@beispiel.de"
```

- **`-t ed25519`:** Nutze den **modernsten Algorithmus** (sicherer und schneller als RSA).
- **`-C "..."`:** Kommentar (z. B. deine E-Mail) – optional, aber hilfreich zur Identifikation.

**Falls `ed25519` nicht unterstützt wird (ältere Systeme):**

```bash
ssh-keygen -t rsa -b 4096 -C "dein_name@beispiel.de"
```

### Schritt 2: Interaktive Abfrage

```txt
Generating public/private ed25519 key pair.
Enter file in which to save the key (/home/benutzer/.ssh/id_ed25519): [Enter]
Enter passphrase (empty for no passphrase): [Deine starke Passphrase]
Enter same passphrase again: [Passphrase wiederholen]
```

- **Speicherort:** Standardmäßig `~/.ssh/id_ed25519` (privater Schlüssel) und `~/.ssh/id_ed25519.pub` (öffentlicher Schlüssel).
- **Passphrase:** **Immer setzen!** Schützt den Schlüssel bei Diebstahl.

---

## Schlüssel anzeigen & verstehen

### Schritt 3: Öffentlichen Schlüssel anzeigen

```bash
cat ~/.ssh/id_ed25519.pub
```

**Beispielausgabe:**

```txt
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOJ4... dein_name@beispiel.de
```

- **Format:** `ssh-<algorithmus> <base64-kodierter Schlüssel> <Kommentar>`

### Schritt 4: Privaten Schlüssel anzeigen (nur für dich!)

```bash
cat ~/.ssh/id_ed25519
```

**Achtung:** Dieser Schlüssel **muss geheim bleiben!**

---

## Schlüssel auf dem Server hinterlegen

### Schritt 5: Öffentlichen Schlüssel auf den Server kopieren

```bash
ssh-copy-id -i ~/.ssh/id_ed25519.pub benutzer@server-ip
```

- **`ssh-copy-id`:** Kopiert den Schlüssel in `~/.ssh/authorized_keys` auf dem Server.
- **Passwort:** Du wirst **einmalig** nach dem Server-Passwort gefragt.

**Manuelle Alternative (falls `ssh-copy-id` nicht verfügbar):**

```bash
cat ~/.ssh/id_ed25519.pub | ssh benutzer@server-ip "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys"
```

---

## SSH-Verbindung testen

### Schritt 6: Verbindung mit dem Schlüssel herstellen

```bash
ssh benutzer@server-ip
```

- **Erste Anmeldung:** Du wirst nach der **Passphrase** für deinen privaten Schlüssel gefragt.
- **Danach:** Kein Server-Passwort mehr nötig!

---

## SSH-Agent für bequeme Nutzung

### Schritt 7: SSH-Agent starten (verwalte Schlüssel im Hintergrund)

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
```

- **`ssh-agent`:** Verwaltet deine Schlüssel und Passphrases im Hintergrund.
- **`ssh-add`:** Fügt den Schlüssel hinzu – du musst die Passphrase **nur einmal** pro Session eingeben.
- Moderne Desktop-Systeme starten `ssh-agent` oft automatisch
- Tipp: SSH-Agent kann **mehrere Schlüssel** gleichzeitig verwalten

---

## Sicherheits-Checkliste

| **Risiko**                     | **Lösung**                                                                 |
|--------------------------------|-----------------------------------------------------------------------------|
| **Schlüssel ohne Passphrase**  | Immer eine **starke Passphrase** setzen!                                   |
| **Schlüssel weitergegeben**    | Privaten Schlüssel **niemals** teilen!                                    |
| **Server-Kompromittierung**    | **Zwei-Faktor-Authentifizierung** (2FA) zusätzlich aktivieren.            |

---

## Fehlerbehebung

| **Problem**                     | **Lösung**                                                                 |
|--------------------------------|-----------------------------------------------------------------------------|
| `Permission denied (publickey)`| Stelle sicher, dass `~/.ssh` und `authorized_keys` die richtigen Zugriffsrechte haben (700/600)         |
| `Agent admitted failure`       | SSH-Agent neu starten: `eval "$(ssh-agent -s)" && ssh-add`.                |
| `No such file or directory`    | Schlüsseldateien im falschen Verzeichnis? Prüfe `~/.ssh/`.                |

- Achte auf neuere OpenSSH-Versionen wegen Security-Patches (CVE-2025-xxxx)
- Prüfe mit `ssh-keygen -lf ~/.ssh/id_ed25519.pub` den Fingerprint zum Vergleich

---

## Nächste Schritte

- [🔗 SSH-Konfiguration optimieren (`~/.ssh/config`)](https://www.ssh.com/academy/ssh/config)
- [🔗 Schlüssel widerrufen (bei Verlust)](https://www.digitalocean.com/community/tutorials/how-to-remove-ssh-keys-from-a-server)
- [🔗 2FA für SSH einrichten](https://www.linode.com/docs/guides/use-google-authenticator-for-two-factor-ssh-authentication/)

---

**🎉 Fertig!**

Du kannst jetzt:

✅ **Sichere SSH-Schlüssel** mit `ssh-keygen` generieren.

✅ **Passwortlose Anmeldung** auf Servern nutzen.

✅ **Best Practices** für SSH-Sicherheit anwenden.

## Weiterführende Themen

- Schlüsselmanagement automatisieren (z.B. mit Ansible oder SSH-Sekret-Management-Tools)
- Zwei-Faktor-Authentifizierung (2FA) ergänzen für erhöhte Sicherheit
- Einsatz von Hardware-Sicherheitsmodulen (HSM) für private Schlüssel bei besonders hohen Sicherheitsanforderungen

**Frage:** Möchtest du Beispiele für `~/.ssh/config` mit mehreren Schlüsseln oder Automatisierung sehen? 🌐

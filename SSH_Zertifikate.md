# 🔐 SSH-Zertifikate für Teams: Sichere & skalierbare Zugriffe

- **Ziel:** **SSH-Zertifikate** statt einzelner Schlüssel nutzen, um **Team-Zugriffe** auf Server zu verwalten – **sicherer, flexibler und skalierbarer** als herkömmliche Schlüssel.
- **Zielgruppe:** DevOps, Sysadmins, Team-Leads.
- **Motivation:** Lerne, wie du **Zertifikate** für dein Team ausstellst, widerrufst und verwaltest – **ohne Schlüssel-Chaos**!

---

## ⚠️ WICHTIGE HINWEISE

- **Zertifikate vs. Schlüssel:** Zertifikate haben ein **Ablaufdatum** und können **widerrufen** werden.
- **Certification Authority (CA):** Ein **vertrauenswürdiger Server** signiert die Zertifikate.
- **OpenSSH 5.4+ (Empfohlen OpenSSH 8.0+):** SSH-Zertifikate werden seit 5.4 unterstützt, empfohlen wird jedoch OpenSSH 8.0 und neuer für bessere Sicherheits- und Feature-Updates (aktuell in 2025)

💡 **Tipp für Admins:**

> SSH-Zertifikate sind ideal für **große Teams** oder **Cloud-Umgebungen**, wo Schlüssel oft rotieren müssen.

---

## Certification Authority (CA) einrichten

### Schritt 1: CA-Schlüsselpaar generieren

```bash
# CA-Schlüssel für User-Zertifikate (ed25519)
ssh-keygen -t ed25519 -f ~/.ssh/ca_user_key

# CA-Schlüssel für Host-Zertifikate (ed25519)
ssh-keygen -t ed25519 -f ~/.ssh/ca_host_key
```

- **`ca_user_key`:** Signiert **Benutzer-Zertifikate**.
- **`ca_host_key`:** Signiert **Host-Zertifikate**.

---

## Benutzer-Zertifikat ausstellen

### Schritt 2: Benutzer-Schlüssel generieren (Team-Mitglied)

```bash
ssh-keygen -t ed25519 -C "teammitglied@beispiel.de" -f ~/.ssh/id_teammitglied
```

### Schritt 3: Zertifikat signieren (Admin)

```bash
ssh-keygen -s ~/.ssh/ca_user_key -I "Teammitglied-Zertifikat" \
  -n teammitglied -V +30d -z 12345 ~/.ssh/id_teammitglied.pub
```

- **`-s`:** CA-Schlüssel zum Signieren.
- **`-I`:** Zertifikat-ID (z. B. "Teammitglied-Zertifikat").
- **`-n`:** Benutzername (kann vom Schlüssel abweichen).
- **`-V +30d`:** Gültigkeit (hier: 30 Tage).
- **`-z 12345`:** Seriennummer (optional).

**Ausgabe:** Das signierte Zertifikat wird in `id_teammitglied-cert.pub` gespeichert.

---

## Zertifikat auf dem Server hinterlegen

### Schritt 4: CA-Public-Key auf dem Server ablegen

```bash
# CA-Public-Key kopieren
scp ~/.ssh/ca_user_key.pub admin@server-ip:/etc/ssh/
```

### Schritt 5: SSH-Server-Konfiguration anpassen

```bash
# /etc/ssh/sshd_config bearbeiten
sudo nano /etc/ssh/sshd_config
```

**Füge folgende Zeilen hinzu:**

```plaintext
TrustedUserCAKeys /etc/ssh/ca_user_key.pub
```

### Schritt 6: SSH-Server neustarten

```bash
sudo systemctl restart sshd
```

---

## Zertifikat nutzen (Team-Mitglied)

### Schritt 7: Benutzer-Schlüssel und Zertifikat in `~/.ssh/` ablegen

```bash
chmod 600 ~/.ssh/id_teammitglied ~/.ssh/id_teammitglied-cert.pub
```

### Schritt 8: SSH-Konfiguration anpassen

```bash
nano ~/.ssh/config
```

```plaintext
Host server
  HostName server-ip
  User teammitglied
  IdentityFile ~/.ssh/id_teammitglied # private key path
  CertificateFile ~/.ssh/id_teammitglied-cert.pub
```

### Schritt 9: Verbindung testen

```bash
ssh server
```

- **Kein Passwort nötig!** Das Zertifikat wird automatisch genutzt.

---

## Zertifikate verwalten

### Schritt 10: Zertifikat widerrufen (Admin)

```bash
# Seriennummer des Zertifikats zur Widerrufsliste hinzufügen
echo "12345" | sudo tee -a /etc/ssh/ca_revoked_keys
```

### Schritt 11: SSH-Server-Konfiguration aktualisieren

```bash
sudo nano /etc/ssh/sshd_config
```

```plaintext
RevokedKeys /etc/ssh/ca_revoked_keys
```

### Schritt 12: SSH-Server neustarten

```bash
sudo systemctl restart sshd
```

---

## Best Practices für SSH-Zertifikate

| **Praktik**                     | **Beschreibung**                                                                 |
|---------------------------------|-----------------------------------------------------------------------------|
| **Kurze Gültigkeit**           | Zertifikate für **7 bis 30 Tage** ausstellen, um Sicherheit gegen Missbrauch zu erhöhen.                           |
| **Widerrufsliste**              | Widerrufsliste konsequent und automatisiert pflegen.                                   |
| **Host-Zertifikate**            | Auch **Server-Hosts** mit Zertifikaten absichern.                         |
| **Automatisierung**             | Zertifikate mit **Ansible**, **Terraform** oder spezialisierten PKI-Systemen automatisieren.                |

---

## Fehlerbehebung

| **Problem**                     | **Lösung**                                                                 |
|---------------------------------|-----------------------------------------------------------------------------|
| `Certificate invalid`           | Prüfe, ob Zertifikat abgelaufen oder Uhrzeit korrekt ist.                      |
| `Key revoked`                   | Ist das Zertifikat in der RevokedKeys-Datei eingetragen?                        |
| `Permission denied`            | CA-Public-Key korrekt in TrustedUserCAKeys eingetragen?               |

---

## Nächste Schritte

- [🔗 SSH-Zertifikate (Hetzner)](https://community.hetzner.com/tutorials/simple-ca-for-ssh/de)
- [🔗 OpenSSH-Zertifikate (Manpage)](https://man.openbsd.org/sshd.8#CERTIFICATES)
- [🔗 Automatisierung mit Ansible](https://docs.ansible.com/projects/ansible/latest/collections/community/crypto/index.html)

---

**🎉 Fertig!**

Du kannst jetzt:

✅ **SSH-Zertifikate** für dein Team ausstellen.

✅ **Zertifikate widerrufen** und verwalten.

✅ **Skalierbare & sichere** Team-Zugriffe einrichten.

**Frage:** Möchtest du sehen, wie man **Host-Zertifikate** für Server signiert oder **automatisierte Zertifikats-Rotation** einrichtet? 🔄

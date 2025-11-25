# 🔄 SSH-Host-Zertifikate & Automatisierte Rotation

- **Ziel:** **Host-Zertifikate** für Server signieren und eine **automatisierte Rotation** einrichten – für **maximale Sicherheit** und **minimalen Verwaltungsaufwand**.
- **Zielgruppe:** DevOps, Sysadmins, Cloud-Admins.
- **Motivation:** Lerne, wie du **Server-Hosts** mit Zertifikaten absicherst und **Zertifikate automatisch rotierst** – wie in modernen Cloud-Umgebungen!

---

## ⚠️ WICHTIGE HINWEISE

- **Host-Zertifikate:** Bestätigen die **Identität des Servers** (wie TLS-Zertifikate für Webserver).
- **Automatisierung:** Nutze **Cronjobs** oder **Ansible** für die Rotation.
- **OpenSSH 5.4+:** Unterstützt Host-Zertifikate (Standard auf modernen Systemen).

💡 **Tipp für Admins:**

> Host-Zertifikate verhindern **Man-in-the-Middle-Angriffe** auf Server-Ebene – besonders wichtig in **Cloud-Umgebungen**!

---

## Host-Zertifikat signieren

### Schritt 1: Host-Schlüssel generieren (auf dem Server)

```bash
# Auf dem Server ausführen
ssh-keygen -t ed25519 -f /etc/ssh/ssh_host_ed25519_key
```

### Schritt 2: Host-Zertifikat signieren (auf der CA)

```bash
# Auf der CA ausführen
ssh-keygen -s ~/.ssh/ca_host_key -I "Host-Zertifikat" \
  -h -n server1 -V +30d -z 67890 /etc/ssh/ssh_host_ed25519_key.pub
```

- **`-h`:** Signiert ein **Host-Zertifikat** (nicht Benutzer-Zertifikat).
- **`-n server1`:** Hostname des Servers.
- **`-V +30d`:** Gültigkeit (90 Tage).
- **`-z 67890`:** Seriennummer.

**Ausgabe:** Das signierte Zertifikat wird in `ssh_host_ed25519_key-cert.pub` gespeichert.

### Schritt 3: Zertifikat auf den Server kopieren

```bash
scp ssh_host_ed25519_key-cert.pub admin@server1:/etc/ssh/
```

### Schritt 4: SSH-Server-Konfiguration anpassen

```bash
# Auf dem Server ausführen
sudo nano /etc/ssh/sshd_config
```

```plaintext
HostCertificate /etc/ssh/ssh_host_ed25519_key-cert.pub
```

### Schritt 5: SSH-Server neustarten

```bash
sudo systemctl restart sshd
```

---

## Automatisierte Zertifikats-Rotation

### Schritt 6: Skript für Zertifikats-Rotation erstellen

```bash
#!/bin/bash
# rotate_host_certs.sh

CA_HOST_KEY=~/.ssh/ca_host_key
SERVER_USER=admin
SERVERS=("server1" "server2" "server3")  # Liste der Server
VALIDITY="+30d"  # Gültigkeit der neuen Zertifikate (Best Practice: 30 Tage Rotationszyklus)

for SERVER in "${SERVERS[@]}"; do
  # Host-Schlüssel vom Server holen
  scp ${SERVER_USER}@${SERVER}:/etc/ssh/ssh_host_ed25519_key.pub /tmp/${SERVER}_host_key.pub

  # Neues Zertifikat signieren
  ssh-keygen -s ${CA_HOST_KEY} -I "Host-Zertifikat-${SERVER}" \
    -h -n ${SERVER} -V ${VALIDITY} -z $(date +%s) /tmp/${SERVER}_host_key.pub

  # Zertifikat zurück auf den Server kopieren
  scp /tmp/${SERVER}_host_key-cert.pub ${SERVER_USER}@${SERVER}:/etc/ssh/ssh_host_ed25519_key-cert.pub

  # SSH-Server neustarten
  ssh ${SERVER_USER}@${SERVER} "sudo systemctl restart sshd"

  # Aufräumen
  rm /tmp/${SERVER}_host_key.pub /tmp/${SERVER}_host_key-cert.pub
done
```

- **Automatisierung:** Das Skript **holt Host-Schlüssel**, **signiert neue Zertifikate** und **aktualisiert die Server**.

### Schritt 7: Skript ausführbar machen

```bash
chmod +x rotate_host_certs.sh
```

### Schritt 8: Cronjob für regelmäßige Rotation einrichten (oder alternativ Ansible für größere Umgebungen)

```bash
# Cronjob alle 30 Tage um 3:00 Uhr morgens
0 3 * * * /pfad/zum/rotate_host_certs.sh >> /var/log/ssh_cert_rotation.log 2>&1
```

---

## Widerruf von Host-Zertifikaten

### Schritt 9: Widerrufsliste für Host-Zertifikate erstellen

```bash
# Auf der CA
echo "67890" | sudo tee -a /etc/ssh/revoked_host_keys
```

**Hinweis:** RevokedKeys-Datei sollte gut geschützt und regelmäßig gewartet werden

### Schritt 10: SSH-Server-Konfiguration aktualisieren

```bash
# Auf dem Server
sudo nano /etc/ssh/sshd_config
```

```plaintext
RevokedKeys /etc/ssh/revoked_host_keys
```

### Schritt 11: SSH-Server neustarten

```bash
sudo systemctl restart sshd
```

---

## Best Practices für Host-Zertifikate & Rotation

| **Praktik**                     | **Beschreibung**                                                                 |
|---------------------------------|-----------------------------------------------------------------------------|
| **Kurze Gültigkeit**           | Host-Zertifikate alle **30–90 Tage** rotieren.                            |
| **Automatisierte Rotation**     | Nutze **Cronjobs** oder **Ansible** für regelmäßige Updates.              |
| **Widerrufsliste**              | Immer eine **Revocation-Liste** für Hosts pflegen.                          |
| **Monitoring**                  | Logge Rotationen (`/var/log/ssh_cert_rotation.log`).                       |

---

## Fehlerbehebung

| **Problem**                     | **Lösung**                                                                 |
|---------------------------------|-----------------------------------------------------------------------------|
| `Host key verification failed`  | Zertifikat abgelaufen? Prüfe `-V` bei der Signatur.                       |
| `Certificate invalid`           |  Hostname oder IP stimmt nicht mit Einträgen in `-n` überein? Prüfe mit `ssh -vvv`.                       |
| `Permission denied`            |   Prüfe Schlüssel- und Zertifikat-Berechtigungen `chmod 600 /etc/ssh/ssh_host_*`.                 |

---

## Nächste Schritte

- [🔗 OpenSSH-Zertifikate (Manpage)](https://man.openbsd.org/sshd.8#CERTIFICATES)
- [🔗 Automatisierung mit Ansible](https://docs.ansible.com/projects/ansible/latest/collections/community/crypto/index.html)
- [🔗 SSH-Zertifikate in Kubernetes](https://kubernetes.io/docs/concepts/cluster-administration/certificates/)
- Empfohlene Tools: HashiCorp Vault, CyberArk SSH Key Manager zur Schlüsselverwaltung und Rotation.

---

**🎉 Fertig!**

Du kannst jetzt:

✅ **Host-Zertifikate** für Server signieren.

✅ **Automatisierte Rotation** einrichten.

✅ **Sichere & skalierbare** SSH-Infrastrukturen betreiben.

**Frage:** Möchtest du sehen, wie man **Benutzer- und Host-Zertifikate in Kubernetes** nutzt oder **Ansible für die Zertifikatsverwaltung** einsetzt? ☸️

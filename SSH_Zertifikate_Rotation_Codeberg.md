# 🚀 SSH-Zertifikate mit Codeberg CI automatisieren

- **Ziel:** **SSH-Zertifikate** für Teams oder Server **automatisch mit Codeberg CI** rotieren – **sicher, transparent und reproduzierbar**.
- **Zielgruppe:** DevOps, Sysadmins, Open-Source-Entwickler:innen.
- **Motivation:** Lerne, wie du **Zertifikate in einer CI-Pipeline** verwaltest – **ohne manuellen Aufwand** und mit **vollständiger Protokollierung**!

---

## ⚠️ WICHTIGE HINWEISE

- **Codeberg CI:** Nutzt **Woodpecker CI Runner** (basierend auf GitLab Runner, kompatibel zu GitLab CI).
- **Geheime Schlüssel:** Nutze **Codeberg CI Variables** für sensible Daten (z. B. CA-Schlüssel).
- **Short-Lived Credentials:** Zertifikate sollten **kurzlebig** sein (z. B. 30 Tage).

💡 **Tipp für Open-Source-Projekte:**
> Mit Codeberg CI kannst du **SSH-Zertifikate für Contributor:innen** automatisch ausstellen – **ohne manuelle Freigabe**!

---

## Vorbereitung: Codeberg-Repository einrichten

### Schritt 1: Repository erstellen

1. Erstelle ein **neues Repository** auf [Codeberg](https://codeberg.org) (z. B. `ssh-certificates`).
2. Klone es lokal:

   ```bash
   git clone https://codeberg.org/dein_benutzer/ssh-certificates.git
   cd ssh-certificates
   ```

---

## CA-Schlüssel als CI-Variable hinterlegen

### Schritt 2: **CA-Schlüssel** als geheime Variable in Codeberg CI speichern

1. Gehe zu **Settings → CI/CD → Variables**.
2. Füge zwei Variablen hinzu:
   - `CA_USER_KEY`: **Privater CA-Schlüssel für Benutzer-Zertifikate** (Base64-kodiert).
   - `CA_HOST_KEY`: **Privater CA-Schlüssel für Host-Zertifikate** (Base64-kodiert).

### Schritt 3: Schlüssel kodieren (lokal)

```bash
# CA-Schlüssel kodieren
cat ~/.ssh/ca_user_key | base64 -w 0 > ca_user_key.b64
cat ~/.ssh/ca_host_key | base64 -w 0 > ca_host_key.b64
```

- Kopiere den Inhalt von `ca_user_key.b64` und `ca_host_key.b64` in die **CI-Variablen**.

---

## Codeberg CI-Pipeline konfigurieren

### Schritt 4: `.codeberg-ci.yml` erstellen

```yaml
# .codeberg-ci.yml
stages:
  - generate
  - deploy

variables:
  CERT_VALIDITY: "+30d"  # Gültigkeit der Zertifikate

# Benutzer-Zertifikate generieren
generate_user_certs:
  stage: generate
  image: alpine/openssh:latest
  script:
    - mkdir -p ~/.ssh
    - echo "$CA_USER_KEY" | base64 -d > ~/.ssh/ca_user_key
    - chmod 600 ~/.ssh/ca_user_key
    - ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_user -N "" -C "user@codeberg.org"
    - ssh-keygen -s ~/.ssh/ca_user_key -I "Codeberg-User-Cert" \
        -n user -V $CERT_VALIDITY -z $(date +%s) ~/.ssh/id_ed25519_user.pub
  artifacts:
    paths:
      - ~/.ssh/id_ed25519_user*
    expire_in: 1 day

# Host-Zertifikate generieren (Beispiel)
generate_host_certs:
  stage: generate
  image: alpine/openssh:latest
  script:
    - mkdir -p ~/.ssh
    - echo "$CA_HOST_KEY" | base64 -d > ~/.ssh/ca_host_key
    - chmod 600 ~/.ssh/ca_host_key
    - ssh-keygen -t ed25519 -f ~/.ssh/ssh_host_ed25519_key -N "" -C "host@codeberg.org"
    - ssh-keygen -s ~/.ssh/ca_host_key -I "Codeberg-Host-Cert" \
        -h -n host.codeberg.org -V $CERT_VALIDITY -z $(date +%s) ~/.ssh/ssh_host_ed25519_key.pub
  artifacts:
    paths:
      - ~/.ssh/ssh_host_ed25519_key*
    expire_in: 1 day

# Zertifikate deployen (Beispiel: Host-Zertifikat)
deploy_host_cert:
  stage: deploy
  image: alpine/openssh:latest
  script:
    - apk add --no-cache openssh-client
    - eval $(ssh-agent -s)
    - echo "$SSH_DEPLOY_KEY" | ssh-add -
    - scp -o StrictHostKeyChecking=no ~/.ssh/ssh_host_ed25519_key* deploy@host.codeberg.org:/etc/ssh/
    - ssh deploy@host.codeberg.org "systemctl restart sshd"
  only:
    - main
```

- **`artifacts`:** Speichert die generierten Zertifikate für 1 Tag.
- **`SSH_DEPLOY_KEY`:** Muss als **CI-Variable** hinterlegt werden (Base64-kodierter SSH-Schlüssel für den Deploy-User).

---

## CI-Pipeline ausführen

### Schritt 5: Pipeline starten

1. Commite die `.codeberg-ci.yml`:

   ```bash
   git add .codeberg-ci.yml
   git commit -m "Add Codeberg CI for SSH certificates"
   git push
   ```

2. Die Pipeline startet **automatisch** auf Codeberg.

---

## Best Practices für Codeberg CI & SSH-Zertifikate

| **Praktik**                     | **Beschreibung**                                                                 |
|---------------------------------|-----------------------------------------------------------------------------|
| **Kurze Gültigkeit**           | Zertifikate nur für **30 Tage** ausstellen.                              |
| **Base64-Kodierung**            | CA-Schlüssel **immer kodiert** in CI-Variablen speichern.                |
| **Artifacts**                   | Generierte Zertifikate als **Artifacts** speichern.                       |
| **Deploy-Schlüssel**            | **Eigenen Deploy-Schlüssel** mit eingeschränkten Rechten nutzen.          |
| **CI Runner Sicherheit**        | Nutze Runner mit minimalen Rechten und sichere Umgebungen (z.B. Woodpecker). |

---

## Fehlerbehebung

| **Problem**                     | **Lösung**                                                                 |
|---------------------------------|-----------------------------------------------------------------------------|
| `Permission denied`            | Berechtigungen prüfen: `chmod 600 ~/.ssh/*`.                              |
| `Invalid format`               | Base64-Kodierung korrekt? Prüfe mit `echo "$VAR" \| base64 -d`.              |
| `Host key verification failed` | `StrictHostKeyChecking=no` temporär nutzen (nur für CI!).                 |

---

## Nächste Schritte

- [🔗 Codeberg CI-Dokumentation](https://docs.codeberg.org/ci/)
- [🔗 SSH-Zertifikate in Kubernetes](https://kubernetes.io/docs/concepts/cluster-administration/certificates/)
- [🔗 Automatisierung mit GitLab CI und SSH (ähnlich)](https://docs.gitlab.com/ci/jobs/ssh_keys/)

---

**🎉 Fertig!**

Du kannst jetzt:

✅ **SSH-Zertifikate** mit **Codeberg CI** automatisieren.

✅ **Benutzer- und Host-Zertifikate** in einer Pipeline generieren.

✅ **Sichere und skalierbare** SSH-Infrastrukturen betreiben.

**Frage:** Möchtest du sehen, wie man **Zertifikate für Git-Access** nutzt oder **Matrix/Element mit SSH-Zertifikaten** absichert? 🔐

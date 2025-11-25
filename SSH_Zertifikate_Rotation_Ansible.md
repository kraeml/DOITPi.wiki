# 🤖 SSH-Zertifikate mit Ansible verwalten

- **Ziel:** **SSH-Zertifikate** für **Benutzer und Hosts** mit **Ansible** automatisiert verwalten – **skalierbar, sicher und reproduzierbar**.
- **Zielgruppe:** DevOps, Sysadmins, Cloud-Admins.
- **Motivation:** Lerne, wie du **Zertifikate für ganze Teams** oder **Server-Flotten** mit einem **einzigen Befehl** verwaltest!

---

## ⚠️ WICHTIGE HINWEISE

- **Ansible 2.8+:** Unterstützt SSH-Zertifikate über das `community.crypto`-Modul. Neuere Versionen (z.B. Ansible 2.15+) bieten verbesserte Stabilität und Features; ein Update wird empfohlen.
- **Inventory:** Definiere **Gruppen** für Benutzer und Hosts.
- **Vault:** Nutze **Ansible Vault** für sensible Daten (z. B. CA-Schlüssel).

💡 **Tipp für DevOps:**
> Mit Ansible kannst du **Zertifikate für 100+ Server** in **Minuten** rotieren – **ohne manuellen Aufwand**!

---

## Vorbereitung: Ansible installieren & konfigurieren

### Schritt 1: Ansible installieren

```bash
sudo apt update && sudo apt install ansible  # Debian/Ubuntu aktuellere Version empfohlen (mind. 2.15)
pip install --upgrade ansible  # Alternative (Python)
```

### Schritt 2: `community.crypto`-Collection installieren

```bash
ansible-galaxy collection install community.crypto
```

Empfohlen ist, die Collection regelmäßig aktuell zu halten (z.B. `--force` verwenden).

### Schritt 3: Inventory-Datei erstellen

```bash
mkdir -p ~/ansible/ssh_certs
cd ~/ansible/ssh_certs
```

```ini
# inventory.ini
[user_certs]
user1 ansible_host=localhost
user2 ansible_host=localhost

[host_certs]
server1 ansible_host=192.168.1.10
server2 ansible_host=192.168.1.11
```

---

## CA-Schlüssel als Ansible-Vault speichern

### Schritt 4: CA-Schlüssel verschlüsseln

```bash
ansible-vault create vars/ca_keys.yml
```

**Inhalt von `ca_keys.yml`:**

```yaml
ca_user_key: |
  -----BEGIN PRIVATE KEY-----
  [Dein privater CA-Schlüssel für Benutzer]
  -----END PRIVATE KEY-----
ca_host_key: |
  -----BEGIN PRIVATE KEY-----
  [Dein privater CA-Schlüssel für Hosts]
  -----END PRIVATE KEY-----
```

---

## Playbook für Benutzer-Zertifikate

### Schritt 5: Playbook für Benutzer-Zertifikate erstellen

```yaml
# user_certs.yml
---
- name: SSH-Benutzer-Zertifikate verwalten
 hosts: user_certs
 vars_files:
   - vars/ca_keys.yml
 tasks:
   - name: Benutzer-Schlüssel generieren (falls nicht existierend)
     community.crypto.openssh_keypair:
       path: "{{ lookup('env','HOME') }}/.ssh/id_ed25519_{{ inventory_hostname }}"
       type: ed25519
       comment: "{{ inventory_hostname }}@beispiel.de"
       force: no

   - name: Zertifikat signieren
     community.crypto.openssh_cert:
       signing_key: "{{ ca_user_key }}"
       public_key: "{{ lookup('file', lookup('env','HOME') + '/.ssh/id_ed25519_' + inventory_hostname + '.pub') }}"
       cert_path: "{{ lookup('env','HOME') }}/.ssh/id_ed25519_{{ inventory_hostname }}-cert.pub"
       type: user
       principals:
         - "{{ inventory_hostname }}"
       validity: +30d
       serial: "{{ 100000 + (ansible_date_time.epoch | int) }}"
```

### Schritt 6: Playbook ausführen

```bash
ansible-playbook user_certs.yml --ask-vault-pass
```

---

## Playbook für Host-Zertifikate

### Schritt 7: Playbook für Host-Zertifikate erstellen

```yaml
# host_certs.yml
---
- name: SSH-Host-Zertifikate verwalten
  hosts: host_certs
  vars_files:
    - vars/ca_keys.yml
  tasks:
    - name: Host-Schlüssel generieren (falls nicht vorhanden)
      community.crypto.openssh_keypair:
        path: /etc/ssh/ssh_host_ed25519_key
        type: ed25519
        force: no
      become: yes

    - name: Host-Zertifikat signieren
      community.crypto.openssh_cert:
        signing_key: "{{ ca_host_key }}"
        public_key: "{{ lookup('file', '/etc/ssh/ssh_host_ed25519_key.pub') }}"
        cert_path: /etc/ssh/ssh_host_ed25519_key-cert.pub
        type: host
        principals:
          - "{{ inventory_hostname }}"
        validity: +90d
        serial: "{{ 200000 + (ansible_date_time.epoch | int) }}"
      become: yes

    - name: SSH-Server neustarten
      service:
        name: sshd
        state: restarted
      become: yes
```

### Schritt 8: Playbook ausführen

```bash
ansible-playbook host_certs.yml --ask-vault-pass
```

---

## Automatisierte Rotation mit Ansible

### Schritt 9: Playbook für Zertifikats-Rotation

```yaml
# rotate_certs.yml
---
- name: SSH-Zertifikate rotieren
  hosts: all
  vars_files:
    - vars/ca_keys.yml
  tasks:
    - name: Benutzer-Zertifikate rotieren
      block:
        - name: Neues Zertifikat signieren
          community.crypto.openssh_cert:
            signing_key: "{{ ca_user_key }}"
            public_key: "{{ lookup('file', '~/.ssh/id_ed25519_{{ inventory_hostname }}.pub') }}"
            cert_path: ~/.ssh/id_ed25519_{{ inventory_hostname }}-cert.pub
            type: user
            principals:
              - "{{ inventory_hostname }}"
            validity: +30d
            serial: "{{ 100000 + (ansible_date_time.epoch | int) }}"
      when: inventory_hostname in groups['user_certs']

    - name: Host-Zertifikate rotieren
      block:
        - name: Neues Host-Zertifikat signieren
          community.crypto.openssh_cert:
            signing_key: "{{ ca_host_key }}"
            public_key: "{{ lookup('file', '/etc/ssh/ssh_host_ed25519_key.pub') }}"
            cert_path: /etc/ssh/ssh_host_ed25519_key-cert.pub
            type: host
            principals:
              - "{{ inventory_hostname }}"
            validity: +90d
            serial: "{{ 200000 + (ansible_date_time.epoch | int) }}"
          become: yes

        - name: SSH-Server neustarten
          service:
            name: sshd
            state: restarted
          become: yes
      when: inventory_hostname in groups['host_certs']
```

### Schritt 10: Cronjob für regelmäßige Rotation

```bash
# Alle 30 Tage um 3:00 Uhr
0 3 * */30 * cd ~/ansible/ssh_certs && ansible-playbook rotate_certs.yml --ask-vault-pass >> /var/log/ansible_ssh_rotation.log 2>&1
```

Cronjob bereinigt für 30-Tage-Intervalle (jeden 30. Tag).

---

## Best Practices für Ansible & SSH-Zertifikate

| **Praktik**                     | **Beschreibung**                                                                 |
|---------------------------------|-----------------------------------------------------------------------------|
| **Ansible Vault**               | **CA-Schlüssel immer verschlüsseln**.                                      |
| **Serial Numbers**              | Eindeutige Seriennummern mit `ansible_date_time.epoch` generieren.         |
| **Validity**                    | **Kurze Gültigkeit** (30–90 Tage) für Zertifikate.                        |
| **Testing**                     | Playbooks vor produktivem Einsatz erst mit `--check` testen.                                       |
| **Version Updates**            | Ansible und community.crypto-Collection regelmäßig aktualisieren.               |

---

## Fehlerbehebung

| **Problem**                     | **Lösung**                                                                 |
|---------------------------------|-----------------------------------------------------------------------------|
| `Failed to sign certificate`     | CA-Schlüssel korrekt? Prüfe `vars/ca_keys.yml`.                           |
| `Permission denied`            | Berechtigungen prüfen: `chmod 600 ~/.ssh/*` bzw. `/etc/ssh/*` bei Hosts.                              |
| `Invalid principal`            | Hostname/Principal stimmt nicht? Prüfe `inventory_hostname`.              |
| `Playbook schlägt fehl`        | Prüfe installierte collection-Version mit `ansible-galaxy collection list`.  |

---

## Nächste Schritte

- [🔗 Ansible-Dokumentation zu `openssh_cert`](https://docs.ansible.com/ansible/latest/collections/community/crypto/openssh_cert_module.html)
- [🔗 SSH-Zertifikate in Kubernetes](https://kubernetes.io/docs/concepts/cluster-administration/certificates/)
- [🔗 Automatisierung mit GitLab CI](https://docs.gitlab.com/ci/jobs/ssh_keys/)

---

**🎉 Fertig!**

Du kannst jetzt:

✅ **SSH-Zertifikate** für **Benutzer und Hosts** mit Ansible verwalten.

✅ **Automatisierte Rotation** einrichten.

✅ **Skalierbare SSH-Infrastrukturen** für Teams betreiben.

**Frage:** Möchtest du sehen, wie man **SSH-Zertifikate in Kubernetes** nutzt oder **GitLab CI für die Automatisierung** einbindet? ⚡

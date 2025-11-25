# 🔐 Asymmetrische Verschlüsselung: Grundlagen, Mathematik & SSH-Anwendung

- **Ziel:** Verstehen, wie asymmetrische Verschlüsselung funktioniert, warum sie sicher ist und wie sie in **SSH** eingesetzt wird.
- **Zielgruppe:** Einsteiger:innen, Entwickler:innen, Lehrkräfte und Maker.
- **Motivation:** In **15 Minuten** die mathematischen und praktischen Grundlagen verstehen – mit Beispielen und direktem SSH-Bezug!

---

## ⚠️ WICHTIGE HINWEISE

- **Keine echten Schlüssel verwenden!** Die Beispiele nutzen kleine Primzahlen – in der Praxis sind diese **viel größer** (z. B. 2048 Bit).
- **Privaten Schlüssel niemals teilen!** Wer ihn besitzt, kann deine Nachrichten entschlüsseln.
- **SSH-Fingerprints prüfen!** Verhindert Man-in-the-Middle-Angriffe. Aktuell wird standardmäßig SHA-256 für Fingerprints verwendet, da es sicherer ist als MD5 oder SHA-1
- **Empfohlener Algorithmus:** Nutze ed25519 statt RSA für neue Schlüssel – kürzer, schneller und sicherer

💡 **Tipp für Lehrkräfte:**
> Nutze das [RSA-Lernmodul der Khan Academy](https://www.khanacademy.org/computing/computer-science/cryptography/modern-crypt/v/rsa-encryption-part-1) für interaktive Übungen. Ideal für **Mathe-Informatik-Projekte** ab Klasse 10!

---

## Einführung: Warum asymmetrische Verschlüsselung?

Asymmetrische Verschlüsselung löst ein zentrales Problem:
**Wie tauscht man sicher Schlüssel aus, wenn jeder mithören könnte?**

### Die zwei Schlüssel

| **Schlüssel**         | **Verwendung**                          | **Beispiel**                     |
|-----------------------|----------------------------------------|----------------------------------|
| **Öffentlicher Schlüssel** | Verschlüsseln von Nachrichten         | Auf Websites, Schlüsselservern   |
| **Privater Schlüssel**     | Entschlüsseln von Nachrichten         | **Geheim** auf deinem Rechner   |

### Einwegfunktion am Beispiel Modulo

Stell dir vor, du rechnest:

**$5^3 \mod 13 = 8$**

- **Verschlüsseln** ($5^3 \mod 13$) ist einfach -> Ergebnis: **8**.
- **Entschlüsseln** (aus **8** wieder **5** machen) ist **ohne privaten Schlüssel** fast unmöglich.

- **Warum?**
Die Modulo-Operation wirkt wie eine **Einbahnstraße**:

- **Vorwärts** (Verschlüsseln) geht schnell.
- **Rückwärts** (Entschlüsseln) ist ohne Schlüssel ein **unlösbares Rätsel**.

---

## Mathematik: RSA-Algorithmus Schritt für Schritt

### Schlüsselerzeugung (vereinfacht)

1. **Wähle zwei Primzahlen** $p$ und $q$:
   - Beispiel: $p = 61$, $q = 53$.
2. **Berechne $n = p \times q$**:
   - $n = 61 \times 53 = 3233$.
3. **Berechne $\phi(n) = (p-1)(q-1)$**:
   - $\phi(n) = 60 \times 52 = 3120$.
4. **Wähle $e$ (öffentlicher Exponent)**, teilerfremd zu $\phi(n)$:
   - Beispiel: $e = 17$.
5. **Berechne $d$ (privater Exponent)**, sodass:
   $d \times e \mod \phi(n) = 1$
   - Ergebnis: $d = 2753$.

**Schlüsselpaar:**

- **Öffentlich:** $(e, n) = (17, 3233)$
- **Privat:** $(d, n) = (2753, 3233)$

```mermaid
graph TD
    A["Wähle p, q (Primzahlen)"] --> B["n = p × q"]
    B --> C["φ(n) = (p-1)(q-1)"]
    C --> D["Wähle e (teilerfremd zu φ)"]
    D --> E["Berechne d: d × e ≡ 1 mod φ"]
    E --> F["Öffentlich: (e, n)"]
    E --> G["Privat: (d, n)"]
```

### Warum ist RSA sicher?

| **Angriff**               | **Schutz durch RSA**                                                                 |
|---------------------------|-------------------------------------------------------------------------------------|
| **Faktorisierung von $n$** | Ohne $p$ und $q$ ist $d$ nicht berechenbar (bei großen Primzahlen).                |
| **Brute Force**           | Bei 2048-Bit-Schlüsseln: **Millionen Jahre Rechenzeit** nötig.                     |
| **Diskreter Logarithmus**  | Selbst mit $e$, $n$ und Geheimtext ist Entschlüsseln ohne $d$ unmöglich.          |

💡 **Merksatz:**
> RSA nutzt die **Schwierigkeit der Primfaktorzerlegung** – je größer $p$ und $q$, desto sicherer!

---

## Anwendung: SSH mit asymmetrischer Verschlüsselung

### Schlüsselerzeugung für SSH

```bash
# Moderner Standard: ed25519 (empfohlen für 2025)
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519

# Alternativ: RSA mit 4096 Bit
ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa
```

- **Öffentlicher Schlüssel:** `~/.ssh/id_rsa.pub` -> Auf den Server kopieren:

  ```bash
  ssh-copy-id user@server-ip
  ```

- **Privater Schlüssel:** `~/.ssh/id_rsa` -> **Geheim halten!**

### SSH-Handshake (vereinfacht)

1. **Client verbindet sich** mit dem Server.
2. **Server sendet** seinen öffentlichen Schlüssel.
3. **Client prüft** den Fingerprint (z. B. `SHA256:AbCd...`).
4. **Beide einigen sich** auf einen **symmetrischen Schlüssel** (z. B. AES-256), der mit dem öffentlichen Schlüssel des Servers verschlüsselt wird.
5. **Authentifizierung**:
   - **Passwort:** Klassisch, aber unsicherer.
   - **Schlüsselbasiert:** Client signiert eine Challenge mit seinem **privaten Schlüssel** – der Server prüft die Signatur mit dem **öffentlichen Schlüssel** des Clients.

- **Warum ist das sicher?**

- **Man-in-the-Middle:** Der Server-Fingerprint wird beim ersten Login bestätigt.
- **Abhören:** Der symmetrische Schlüssel wird **verschlüsselt** übertragen.
- **Key Rotation:** Regelmäßiges Austauschen von Schlüsseln erhöht die Sicherheit

---

## FAQ & Fehlerbehebung

| **Problem**                     | **Lösung**                                                                 |
|---------------------------------|-----------------------------------------------------------------------------|
| `Permission denied (publickey)` | Schlüssel auf dem Server fehlt oder falsche Berechtigungen: `chmod 600 ~/.ssh/id_ed25519` |
| SSH-Verbindung langsam         | Algorithmus wechseln: `-c aes128-ctr` (schneller, aber weniger sicher).   |
| Fingerprint ändert sich        | **Warnung!** Möglicher Angriff – Verbindung abbrechen und prüfen.          |
| Schlüssel-Rotation             | Nutze ssh-keygen -R server-ip und ersetze den Schlüssel im authorized_keys-File |

---

## Nächste Schritte

- [🔗 SSH-Schlüssel mit `ssh-keygen` erzeugen (Ubuntu-Dokumentation)](https://ubuntu.com/server/docs/service-openssh)
- [🔗 SSH-Hardening Guide (SSH Audit)](https://www.ssh-audit.com/hardening_guides.html)
- [🔗 RSA in OpenSSL testen (OpenSSL Cookbook)](https://www.feistyduck.com/books/openssl-cookbook/)
- [🔗 SSH-Zertifikate für automatisierte Key-Rotation (GitHub Docs)](https://docs.github.com/de/enterprise-cloud@latest/organizations/managing-git-access-to-your-organizations-repositories/about-ssh-certificate-authorities)

---

**🎉 Fertig!**

Du kannst jetzt:

✅ Die **Mathematik hinter RSA** erklären.

✅ **SSH-Schlüssel** sicher generieren und nutzen.

✅ **Angriffe** auf asymmetrische Verschlüsselung verstehen.

**Möchtest du ein Live-Beispiel mit `ssh-keygen` durchgehen oder hast du Fragen zur Primzahlauswahl?** 🚀

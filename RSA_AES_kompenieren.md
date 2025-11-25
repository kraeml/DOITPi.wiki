# 🔐 Hybridverschlüsselung: RSA + AES kombinieren

- **Ziel:** Sichere Verschlüsselung großer Daten mit **RSA für den Schlüsselaustausch** und **AES für die eigentliche Verschlüsselung**.
- **Zielgruppe:** Entwickler:innen, Lehrkräfte, Maker.
- **Motivation:** Lerne, wie moderne Systeme (z. B. HTTPS, SSH) **effizient und sicher** Daten verschlüsseln!

---

## ⚠️ WICHTIGE HINWEISE

- **RSA allein ist langsam** für große Daten – daher kombinieren wir es mit **AES**.
- **AES** ist schnell und sicher für große Datenmengen.
- **OpenSSL** übernimmt die schwere Arbeit für uns.

💡 **Tipp für Lehrkräfte:**

> Zeige den Unterschied zwischen **symmetrischer** (AES) und **asymmetrischer** (RSA) Verschlüsselung. Nutze [CyberChef](https://gchq.github.io/CyberChef/) für Live-Demos!

---

## Vorbereitung: Schlüssel generieren

### Schritt 1: RSA-Schlüsselpaar erstellen (falls noch nicht vorhanden)

```bash
# Empfehlung: moderner und empfohlener Befehl seit OpenSSL 1.1.1+
openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:3072 \
-out private_key.pem
openssl rsa -in private_key.pem -pubout -out public_key.pem
```

### Schritt 2: Zufälligen AES-Schlüssel generieren

```bash
openssl rand -hex 32 > aes_key.txt
```

- **`32`:** 256 Bit (für AES-256).

---

## AES-Schlüssel mit RSA verschlüsseln

### Schritt 3: AES-Schlüssel mit dem öffentlichen RSA-Schlüssel verschlüsseln

```bash
openssl pkeyutl -encrypt -pubin -inkey public_key.pem \
-in aes_key.txt -out encrypted_aes_key.bin
```

- **Ergebnis:** `encrypted_aes_key.bin` (der verschlüsselte AES-Schlüssel).

---

## Daten mit AES verschlüsseln

### Schritt 4: Die eigentliche Nachricht mit AES-256 verschlüsseln

```bash
# Empfehlung: AEAD-Modus für Authentizität (falls OpenSSL-Version unterstützt)
openssl enc -aes-256-gcm -salt -in nachricht.txt -out verschluesselt.bin \
-pass file:aes_key.bin
```

```bash
# Alternativ (ältere Version/cbc Modus): 
openssl enc -aes-256-cbc -salt -in nachricht.txt -out verschluesselt.bin \
-pass file:aes_key.bin
```

- **Hinweis:** CBC alleine schützt nicht vor Manipulation! Nutze GCM oder ergänze HMAC.

---

## Daten übertragen (simuliert)

### Schritt 5: Beide Dateien (verschlüsselte Daten + verschlüsselten AES-Schlüssel) "übertragen"

```bash
# Simulierte Übertragung: Beide Dateien in ein Verzeichnis kopieren
mkdir -p uebertragung
cp verschluesselt.bin encrypted_aes_key.bin uebertragung/
```

---

## Daten empfangen & entschlüsseln

### Schritt 6: AES-Schlüssel mit dem privaten RSA-Schlüssel entschlüsseln

```bash
openssl pkeyutl -decrypt -inkey private_key.pem \
-in uebertragung/encrypted_aes_key.bin -out entschluesselter_aes_key.txt
```

### Schritt 7: Daten mit dem entschlüsselten AES-Schlüssel entschlüsseln

```bash
openssl enc -d -aes-256-cbc -in uebertragung/verschluesselt.bin \
-out entschluesselt.txt -pass file:entschluesselter_aes_key.txt
```

### Schritt 8: Entschlüsselte Nachricht anzeigen

```bash
cat entschluesselt.txt
```

**Beispielausgabe:**

```txt
Hallo DOITPi! Dies ist eine geheime Nachricht, die hybrid verschlüsselt wurde.
```

---

## Warum Hybridverschlüsselung?

| **Vorteile**                     | **Nachteile von reinem RSA**                |
|----------------------------------|---------------------------------------------|
| **Schnell** (AES für Daten).     | Langsam für große Daten.                    |
| **Sicher** (RSA für Schlüsselaustausch). | Größenlimit (max. ~256 Bytes bei 2048 Bit). |
| **Praktisch** (wie bei HTTPS).   | Keine Stromchiffre (kein Streaming).        |

💡 **Merksatz:**

> **RSA verschlüsselt den AES-Schlüssel**, **AES verschlüsselt die Daten** – das Beste aus beiden Welten!

---

## FAQ & Fehlerbehebung

| **Problem**               | **Ursache**                   | **Lösung**                                            |
|---------------------------|-------------------------------|-------------------------------------------------------|
| `bad decrypt` bei AES           | Falscher Schlüssel, Modus oder beschädigte Datei     | Schlüssel und Dateien prüfen, evtl. Modus anpassen    |
| `RSA operation error`           | Falscher oder inkompatibler RSA-Schlüssel             | Privaten Schlüssel prüfen und korrekte Dateien nutzen |
| Datei ist zu groß für RSA       | Nachricht überschreitet die maximale RSA-Datenlänge  | Hybridverschlüsselung verwenden                         |
| Probleme bei Schlüsseldateien   | Falsche Pfade, Formate oder Berechtigungen            | Pfade kontrollieren, korrekte PEM-Formate nutzen, Berechtigungen anpassen |

---

## Nächste Schritte

- [🔗 Hybridverschlüsselung in TLS/SSL (Mozilla)](https://developer.mozilla.org/en-US/docs/Web/Security/Transport_Layer_Security)
- [🔗 OpenSSL-Dokumentation zu `enc`](https://www.openssl.org/docs/man1.1.1/man1/enc.html)
- [🔗 AES vs. RSA: Vergleich (Cloudflare)](https://www.cloudflare.com/de-de/learning/ssl/what-is-encryption/)

---

**🎉 Fertig!**

Du hast jetzt:

✅ **Hybridverschlüsselung** mit RSA + AES umgesetzt.

✅ Verstanden, warum **moderne Systeme** so arbeiten.

✅ Eine **sichere und effiziente** Methode für große Daten kennengelernt.

**Frage:** Möchtest du sehen, wie man das Ganze in **Python** oder **Bash-Skripten** automatisiert? 🐍

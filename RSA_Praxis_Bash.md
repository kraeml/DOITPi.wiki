# 📄 PDF-Datei sicher verschlüsseln: RSA + AES in Bash

**Ziel:** Eine **echte PDF-Datei** mit Hybridverschlüsselung (RSA + AES) sichern – wie in professionellen Anwendungen.
**Zielgruppe:** Sysadmins, Entwickler:innen, Lehrkräfte.
**Motivation:** Lerne, wie du **sensible Dokumente** (z. B. Verträge, Rechnungen) **sicher verschlüsselst** – direkt in der Bash!

---

## ⚠️ WICHTIGE HINWEISE

- **Sicherheit:** Nutze **2048-Bit-RSA** und **AES-256** für echte Daten.
- **Dateigröße:** Funktioniert für **beliebige PDF-Größen** (auch 100+ MB).
- **OpenSSL:** Installiere OpenSSL mit:

  ```bash
  sudo apt update && sudo apt install openssl  # Debian/Ubuntu
  ```

💡 **Tipp für Lehrkräfte:**
> Nutze dieses Beispiel, um **Datenschutz** im Unterricht zu thematisieren. Zeige, wie **Hybridverschlüsselung** in der Praxis (z. B. bei E-Mail-Anhängen) eingesetzt wird!

---

## Beispieldatei vorbereiten

### Schritt 1: Eine PDF-Datei erstellen oder verwenden

```bash
# Beispiel: Leere PDF erstellen (oder eigene Datei verwenden)
echo "%PDF-1.4" > vertrag.pdf
echo "Dies ist ein vertraulicher Vertrag." >> vertrag.pdf
```

**Hinweis:** Ersetze `vertrag.pdf` durch deine **echte PDF-Datei** (z. B. `rechnung.pdf`).

---

## RSA-Schlüsselpaar generieren

### Schritt 2: RSA-Schlüssel für den Empfänger erstellen

```bash
# RSA-Schlüsselpaar generieren (mindestens 3072 Bit empfohlen für bessere Sicherheit)
openssl genrsa -out empfaenger_private_key.pem 2048

# Öffentlichen Schlüssel extrahieren (für den Sender)
openssl rsa -in empfaenger_private_key.pem -pubout -out empfaenger_public_key.pem
```

- **`empfaenger_private_key.pem`:** Bleibt beim Empfänger.
- **`empfaenger_public_key.pem`:** Wird an den Sender übergeben.

---

## PDF mit AES verschlüsseln

### Schritt 3: Zufälligen AES-256-Schlüssel generieren

```bash
# AES-Schlüssel besser im Binärformat erzeugen (keine Hex), um Encoding-Probleme zu vermeiden
openssl rand 32 > aes_key.bin
```

### Schritt 4: PDF mit AES-256-CBC verschlüsseln

```bash
openssl enc -aes-256-cbc -salt -in vertrag.pdf -out vertrag.enc \
-pass file:aes_key.bin
```

- **`vertrag.enc`:** Die verschlüsselte PDF-Datei.

---

## AES-Schlüssel mit RSA verschlüsseln

### Schritt 5: AES-Schlüssel mit dem öffentlichen RSA-Schlüssel des Empfängers verschlüsseln

```bash
openssl pkeyutl -encrypt -pubin -inkey empfaenger_public_key.pem \
-in aes_key.bin -out encrypted_aes_key.bin
```

- **`encrypted_aes_key.bin`:** Der verschlüsselte AES-Schlüssel (nur für den Empfänger lesbar).

---

## Dateien "übertragen" (simuliert)

### Schritt 6: Beide Dateien in ein Übertragungsverzeichnis kopieren

```bash
mkdir -p uebertragung
cp vertrag.enc encrypted_aes_key.bin uebertragung/
```

**In der Praxis:**

- **`vertrag.enc`** und **`encrypted_aes_key.bin`** werden z. B. per E-Mail oder Cloud-Speicher übertragen.

---

## PDF beim Empfänger entschlüsseln

### Schritt 7: AES-Schlüssel mit dem privaten RSA-Schlüssel entschlüsseln

```bash
openssl pkeyutl -decrypt -inkey empfaenger_private_key.pem \
-in uebertragung/encrypted_aes_key.bin -out entschluesselter_aes_key.bin
```

### Schritt 8: PDF mit dem entschlüsselten AES-Schlüssel entschlüsseln

```bash
openssl enc -d -aes-256-cbc -in uebertragung/vertrag.enc \
-out vertrag_entschluesselt.pdf -pass file:entschluesselter_aes_key.bin
```

### Schritt 9: Entschlüsselte PDF öffnen

```bash
xdg-open vertrag_entschluesselt.pdf  # Linux
# oder:
open vertrag_entschluesselt.pdf     # macOS
```

**Ergebnis:** Die originale PDF-Datei wird angezeigt.

---

## Komplettes Bash-Skript für Sender & Empfänger

### Skript für den Sender

```bash
#!/bin/bash
# hybrid_encrypt.sh <pdf_datei> <public_key.pem>

PDF=$1
PUBLIC_KEY=$2

# AES-Schlüssel generieren
openssl rand > aes_key.bin

# PDF mit AES verschlüsseln
openssl enc -aes-256-cbc -salt -in "$PDF" -out "${PDF}.enc" -pass file:aes_key.bin

# AES-Schlüssel mit RSA verschlüsseln
openssl pkeyutl -encrypt -pubin -inkey "$PUBLIC_KEY" -in aes_key.bin -out encrypted_aes_key.bin

# Dateien für Übertragung vorbereiten
mkdir -p uebertragung
cp "${PDF}.enc" encrypted_aes_key.bin uebertragung/

echo "Verschlüsselung abgeschlossen. Übertrage folgende Dateien:"
echo "- uebertragung/${PDF}.enc"
echo "- uebertragung/encrypted_aes_key.bin"
```

### Skript für den Empfänger

```bash
#!/bin/bash
# hybrid_decrypt.sh <verschluesselte_pdf> <private_key.pem>

ENC_PDF=$1
PRIVATE_KEY=$2

# AES-Schlüssel entschlüsseln
openssl pkeyutl -decrypt -inkey "$PRIVATE_KEY" \
-in encrypted_aes_key.bin -out entschluesselter_aes_key.bin

# PDF entschlüsseln
openssl enc -d -aes-256-cbc -in "$ENC_PDF" \
-out "${ENC_PDF%.enc}_entschluesselt.pdf" -pass file:entschluesselter_aes_key.bin

echo "PDF entschlüsselt: ${ENC_PDF%.enc}_entschluesselt.pdf"
```

---

## Sicherheits-Checkliste

| **Risiko**                     | **Lösung**                                                                 |
|--------------------------------|-----------------------------------------------------------------------------|
| **Schlüsselverlust**           | Privaten Schlüssel **sicher aufbewahren** (z. B. in einem Passwort-Manager). |
| **Schwache Passwörter**        | **Keine Passwörter** nutzen – nur Schlüsseldateien.                     |
| **Unverschlüsselte Metadaten** | PDF-Metadaten vorher bereinigen (z. B. mit `exiftool`).                  |

---

## FAQ & Fehlerbehebung

| **Problem**                     | **Lösung**                                                                 |
|---------------------------------|-----------------------------------------------------------------------------|
| `bad decrypt`                   | Falscher Schlüssel oder beschädigte Datei. Prüfe die Übertragung.       |
| `unable to load Private Key`    | Berechtigungen prüfen: `chmod 600 empfaenger_private_key.pem`.           |
| PDF wird nicht angezeigt        | Prüfe, ob die Datei korrekt entschlüsselt wurde (`file vertrag_entschluesselt.pdf`). |

---

## 🔄 Nächste Schritte

- [🔗 OpenSSL-Dokumentation für `enc`](https://www.openssl.org/docs/man1.1.1/man1/enc.html)
- [🔗 PDF-Metadaten bereinigen (exiftool)](https://exiftool.org/)
- [🔗 Sichere Dateiübertragung mit `scp`](https://linuxize.com/post/how-to-use-scp-command-to-securely-transfer-files/)

---

**🎉 Fertig!**

Du kannst jetzt:

✅ **PDF-Dateien** sicher mit Hybridverschlüsselung schützen.

✅ **RSA + AES** in der Bash kombinieren – wie die Profis!

✅ **Sensible Dokumente** vor unbefugtem Zugriff schützen.

**Frage:** Möchtest du sehen, wie man das Ganze in ein **automatisiertes Backup-Skript** integriert? 🗄️

# 🐧 Hybridverschlüsselung mit Bash: RSA + AES

- **Ziel:** Eine sichere Hybridverschlüsselung in der Bash umsetzen – **RSA für den Schlüsselaustausch** und **AES für die Datenverschlüsselung**.
- **Zielgruppe:** Entwickler:innen, Sysadmins, Lehrkräfte.
- **Motivation:** Lerne, wie du **große Dateien sicher verschlüsselst** – direkt in der Kommandozeile!

---

## ⚠️ WICHTIGE HINWEISE

- **Sicherheit:** Nutze **mindestens 2048-Bit-RSA** und **AES-256** in der Praxis.
- **OpenSSL:** Installiere OpenSSL mit:

  ```bash
  sudo apt update && sudo apt install openssl  # Debian/Ubuntu
  ```

- **Dateigrößen:** Diese Methode funktioniert für **beliebige Dateigrößen**.

💡 **Tipp für Lehrkräfte:**
> Nutze dieses Skript, um **kryptografische Konzepte** in der Shell zu demonstrieren. Zeige den Unterschied zwischen **symmetrischer** und **asymmetrischer** Verschlüsselung!

---

## RSA-Schlüsselpaar generieren

### Schritt 1: RSA-Schlüssel erstellen

```bash
# RSA-Schlüssel generieren (mind. 3072 Bit empfohlen für erhöhte Sicherheit)
openssl genrsa -out private_key.pem 2048

# Öffentlichen Schlüssel extrahieren
openssl rsa -in private_key.pem -pubout -out public_key.pem
```

---

## AES-Schlüssel generieren

### Schritt 2: Zufälligen AES-256-Schlüssel erstellen

```bash
# Zufälligen AES-256-Schlüssel generieren (32 Bytes Binär besser als Hex, Vermeidung von Encoding-Problemen)
openssl rand 32 > aes_key.bin
```

---

## AES-Schlüssel mit RSA verschlüsseln

### Schritt 3: AES-Schlüssel mit dem öffentlichen RSA-Schlüssel verschlüsseln

```bash
# AES-Schlüssel mit RSA verschlüsseln
openssl pkeyutl -encrypt -pubin -inkey public_key.pem \
-in aes_key.bin -out encrypted_aes_key.bin
```

---

## Datei mit AES verschlüsseln

### Schritt 4: Eine Datei mit AES-256-CBC verschlüsseln

```bash
# Beispieldatei erstellen (oder eigene Datei verwenden)
echo "Hallo DOITPi! Dies ist eine geheime Datei." > geheim.txt

# Datei mit AES verschlüsseln
openssl enc -aes-256-cbc -salt -in geheim.txt -out verschluesselt.bin \
-pass file:aes_key.txt
# Für bessere Sicherheit: GCM oder CCM Modus (sofern OpenSSL Version unterstützt)
# openssl enc -aes-256-gcm -salt -in geheim.txt -out verschluesselt.bin -pass file:aes_key.bin

# Alternativ CBC mit Salt und korrektem Padding, HMAC fehlt aber weiterhin
openssl enc -aes-256-cbc -salt -in geheim.txt -out verschluesselt.bin \
-pass file:aes_key.bin
```

- **`-salt`:** Fügt eine Zufallszahl hinzu für zusätzliche Sicherheit.
- **`-pass file:aes_key.txt`:** Nutze den AES-Schlüssel aus der Datei.

---

## Dateien "übertragen" (simuliert)

### Schritt 5: Beide Dateien (verschlüsselte Datei + verschlüsselten AES-Schlüssel) in ein Verzeichnis kopieren

```bash
mkdir -p uebertragung
cp verschluesselt.bin encrypted_aes_key.bin uebertragung/
```

---

## Dateien empfangen & entschlüsseln

### Schritt 6: AES-Schlüssel mit dem privaten RSA-Schlüssel entschlüsseln

```bash
# AES-Schlüssel entschlüsseln
openssl pkeyutl -decrypt -inkey private_key.pem \
-in uebertragung/encrypted_aes_key.bin -out entschluesselter_aes_key.bin
```

### Schritt 7: Datei mit dem entschlüsselten AES-Schlüssel entschlüsseln

```bash
# Datei mit AES entschlüsseln (Binärdatei als Key! Achtung: Dateiendung sollte .bin sein)
openssl enc -d -aes-256-cbc -in uebertragung/verschluesselt.bin \
-out entschluesselt.txt -pass file:entschluesselter_aes_key.bin
```

### Schritt 8: Entschlüsselte Datei anzeigen

```bash
cat entschluesselt.txt
```

**Beispielausgabe:**

```txt
Hallo DOITPi! Dies ist eine geheime Datei.
```

---

## Komplettes Bash-Skript

### Schritt 9: Alles in einem Skript automatisieren

```bash
#!/bin/bash

# 1. RSA-Schlüssel generieren
openssl genrsa -out private_key.pem 2048
openssl rsa -in private_key.pem -pubout -out public_key.pem

# 2. AES-Schlüssel generieren
openssl rand -hex 32 > aes_key.txt

# 3. AES-Schlüssel mit RSA verschlüsseln
openssl pkeyutl -encrypt -pubin -inkey public_key.pem -in aes_key.txt -out encrypted_aes_key.bin

# 4. Beispieldatei erstellen und mit AES verschlüsseln
echo "Hallo DOITPi! Dies ist eine geheime Datei." > geheim.txt
openssl enc -aes-256-cbc -salt -in geheim.txt -out verschluesselt.bin -pass file:aes_key.txt

# 5. "Übertragung" simulieren
mkdir -p uebertragung
cp verschluesselt.bin encrypted_aes_key.bin uebertragung/

# 6. AES-Schlüssel entschlüsseln
openssl pkeyutl -decrypt -inkey private_key.pem -in uebertragung/encrypted_aes_key.bin -out entschluesselter_aes_key.txt

# 7. Datei entschlüsseln
openssl enc -d -aes-256-cbc -in uebertragung/verschluesselt.bin -out entschluesselt.txt -pass file:entschluesselter_aes_key.txt

# 8. Ergebnis anzeigen
echo "Entschlüsselte Datei:"
cat entschluesselt.txt
```

### Schritt 10: Skript ausführbar machen und starten

```bash
chmod +x hybrid_verschluesselung.sh
./hybrid_verschluesselung.sh
```

---

## FAQ & Fehlerbehebung

| **Problem**                     | **Lösung**                                                                 |
|---------------------------------|-----------------------------------------------------------------------------|
| `bad decrypt`                   | Falscher Schlüssel oder beschädigte Datei. Prüfe die Dateien.            |
| `unable to load Private Key`    | Berechtigungen prüfen: `chmod 600 private_key.pem`.                      |
| `iv undefined`                  | Datei wurde nicht mit `-salt` verschlüsselt. Nutze `-salt` beim Verschlüsseln. |

---

## Nächste Schritte

- [🔗 OpenSSL-Dokumentation zu `enc`](https://www.openssl.org/docs/man1.1.1/man1/enc.html)  
  Offizielle Dokumentation zu OpenSSL Verschlüsselungsbefehlen.

- [🔗 OpenSSL-Dokumentation zu `pkeyutl`](https://www.openssl.org/docs/man1.1.1/man1/pkeyutl.html)  
  Offizielle Anleitung zum Schlüsselmanagement per `pkeyutl`.

- [🔗 Python Encryption Tutorial (Real Python)](https://realpython.com/lessons/encryption/)  
  Aktuelle Einführung in Verschlüsselung mit Python, inklusive symmetrischer und asymmetrischer Verfahren.

---

**🎉 Fertig!**

Du kannst jetzt:

✅ **Hybridverschlüsselung** in der Bash umsetzen.

✅ **RSA** für den Schlüsselaustausch und **AES** für die Daten nutzen.

✅ **Große Dateien sicher verschlüsseln** – direkt in der Kommandozeile!

**Frage:** Möchtest du ein **realistisches Beispiel** mit echten Dateien (z. B. PDFs) sehen oder die **Integration in ein Backup-Skript**? 🗄️

# 🐍 Hybridverschlüsselung mit Python: RSA + AES

- **Ziel:** Eine sichere Hybridverschlüsselung in Python implementieren – **RSA für den Schlüsselaustausch** und **AES für die Datenverschlüsselung**.
- **Zielgruppe:** Entwickler:innen, Lehrkräfte, Maker.
- **Motivation:** Lerne, wie du **große Daten sicher verschlüsselst** – genau wie in TLS/SSL!

---

## ⚠️ WICHTIGE HINWEISE

- **Sicherheit:** Nutze **mindestens 2048-Bit-RSA** und **AES-256** in der Praxis.
- **Abhängigkeiten:** Installiere `cryptography` mit:

  ```bash
  pip install cryptography
  ```

- **Python-Version:** Getestet mit **Python 3.8+**.

💡 **Tipp für Lehrkräfte:**
> Nutze diesen Code, um **kryptografische Konzepte** im Unterricht zu veranschaulichen. Zeige den Unterschied zwischen **symmetrischer** und **asymmetrischer** Verschlüsselung!

---

## RSA-Schlüsselpaar generieren

### Schritt 1: RSA-Schlüssel mit `cryptography` erstellen (empfohlen mind. 3072 Bit)

```python
from cryptography.hazmat.primitives.asymmetric import rsa, padding
from cryptography.hazmat.primitives import serialization, hashes

# RSA-Schlüsselpaar mit 3072 Bit (BSI 2025 Empfehlung)
private_key = rsa.generate_private_key(
    public_exponent=65537,
    key_size=3072,
)

# Öffentlichen Schlüssel extrahieren
public_key = private_key.public_key()

# Schlüssel in Dateien speichern (PEM-Format)
with open("private_key.pem", "wb") as f:
    f.write(private_key.private_bytes(
        encoding=serialization.Encoding.PEM,
        format=serialization.PrivateFormat.PKCS8,
        encryption_algorithm=serialization.NoEncryption(),
    ))

with open("public_key.pem", "wb") as f:
    f.write(public_key.public_bytes(
        encoding=serialization.Encoding.PEM,
        format=serialization.PublicFormat.SubjectPublicKeyInfo,
    ))
```

---

## AES-Schlüssel generieren

### Schritt 2: Zufälligen AES-256-Schlüssel erzeugen (Binär, keine Hex)

```python
import os

# Zufälligen AES 256 Schlüssel (32 Bytes) generieren
aes_key = os.urandom(32)

# In Binärdatei speichern
with open("aes_key.bin", "wb") as f:
    f.write(aes_key)
```

---

## AES-Schlüssel mit RSA verschlüsseln

### Schritt 3: AES-Schlüssel mit dem öffentlichen RSA-Schlüssel verschlüsseln

```python
# Öffentlichen Schlüssel laden
with open("public_key.pem", "rb") as f:
    public_key = serialization.load_pem_public_key(f.read())

# AES-Schlüssel verschlüsseln
encrypted_aes_key = public_key.encrypt(
    aes_key,
    padding.OAEP(
        mgf=padding.MGF1(algorithm=hashes.SHA256()),
        algorithm=hashes.SHA256(),
        label=None,
    ),
)

# Verschlüsselten AES-Schlüssel speichern
with open("encrypted_aes_key.bin", "wb") as f:
    f.write(encrypted_aes_key)
```

---

## Daten mit AES verschlüsseln

### Schritt 4: Nachricht mit AES-256-GCM verschlüsseln (empfohlener Authentifizierter Modus)

```python
from cryptography.hazmat.primitives.ciphers.aead import AESGCM

message = b"Hallo DOITPi! Dies ist eine geheime Nachricht."
aesgcm = AESGCM(aes_key)
nonce = os.urandom(12)  # 96-bit Nonce empfohlen
ct = aesgcm.encrypt(nonce, message, None)

# Nonce + Chiffre speichern
with open("verschluesselt.bin", "wb") as f:
    f.write(nonce + ct)
```

Hinweis: Wenn du weiter CBC verwenden willst, bitte zusätzlich einen MAC (HMAC) implementieren.

---

## Daten entschlüsseln

### Schritt 5: AES-Schlüssel mit dem privaten RSA-Schlüssel entschlüsseln

```python
# Privaten Schlüssel laden
with open("private_key.pem", "rb") as f:
    private_key = serialization.load_pem_private_key(
        f.read(),
        password=None,
    )

# Verschlüsselten AES-Schlüssel laden
with open("encrypted_aes_key.bin", "rb") as f:
    encrypted_aes_key = f.read()

# AES-Schlüssel entschlüsseln
decrypted_aes_key = private_key.decrypt(
    encrypted_aes_key,
    padding.OAEP(
        mgf=padding.MGF1(algorithm=hashes.SHA256()),
        algorithm=hashes.SHA256(),
        label=None,
    ),
)
```

### Schritt 6: Nachricht mit AES-256-GCM entschlüsseln

```python
with open("verschluesselt.bin", "rb") as f:
    data = f.read()
    nonce = data[:12]
    ct = data[12:]

aesgcm = AESGCM(decrypted_aes_key)
decrypted_message = aesgcm.decrypt(nonce, ct, None)

print("Entschlüsselte Nachricht:", decrypted_message.decode())
```

**Beispielausgabe:**

```txt
Entschlüsselte Nachricht: Hallo DOITPi! Dies ist eine geheime Nachricht.
```

---

## Komplettes Python-Skript

### Schritt 7: Alles in einem Skript

```python
from cryptography.hazmat.primitives.asymmetric import rsa, padding
from cryptography.hazmat.primitives import serialization, hashes
from cryptography.hazmat.primitives.ciphers.aead import AESGCM
import os

# 1. RSA-Schlüssel generieren (3072 Bit)
private_key = rsa.generate_private_key(public_exponent=65537, key_size=3072)
public_key = private_key.public_key()

# 2. AES-Schlüssel generieren
aes_key = os.urandom(32)

# 3. AES-Schlüssel mit RSA verschlüsseln
encrypted_aes_key = public_key.encrypt(
    aes_key,
    padding.OAEP(mgf=padding.MGF1(hashes.SHA256()), algorithm=hashes.SHA256(), label=None),
)

# 4. Nachricht mit AES-GCM verschlüsseln
message = b"Hallo DOITPi! Dies ist eine geheime Nachricht."
nonce = os.urandom(12)
aesgcm = AESGCM(aes_key)
encrypted_message = aesgcm.encrypt(nonce, message, None)

# 5. Daten speichern
with open("private_key.pem", "wb") as f:
    f.write(private_key.private_bytes(
        encoding=serialization.Encoding.PEM,
        format=serialization.PrivateFormat.PKCS8,
        encryption_algorithm=serialization.NoEncryption(),
    ))
with open("encrypted_aes_key.bin", "wb") as f:
    f.write(encrypted_aes_key)
with open("verschluesselt.bin", "wb") as f:
    f.write(nonce + encrypted_message)

# 6. Daten entschlüsseln
with open("private_key.pem", "rb") as f:
    private_key = serialization.load_pem_private_key(f.read(), password=None)
with open("encrypted_aes_key.bin", "rb") as f:
    encrypted_aes_key = f.read()
with open("verschluesselt.bin", "rb") as f:
    data = f.read()
    nonce = data[:12]
    encrypted_message = data[12:]

decrypted_aes_key = private_key.decrypt(
    encrypted_aes_key,
    padding.OAEP(mgf=padding.MGF1(hashes.SHA256()), algorithm=hashes.SHA256(), label=None),
)

aesgcm = AESGCM(decrypted_aes_key)
decrypted_message = aesgcm.decrypt(nonce, encrypted_message, None)

print("Entschlüsselte Nachricht:", decrypted_message.decode())
```

---

## FAQ & Fehlerbehebung

| **Problem**                     | **Ursache**                                       | **Lösung**                                               |
|---------------------------------|-------------------------------------------------|----------------------------------------------------------|
| `ValueError: Invalid tag`       | Falscher Schlüssel, Nonce oder beschädigte Datei | Dateien auf Konsistenz prüfen, AEAD-Modus nutzen          |
| `TypeError: Not a valid RSA key`| Falsches Schlüsselformat                          | PEM-Format verwenden, Schlüssel prüfen                    |
| Langsame Performance            | Daten komplett mit RSA verschlüsselt              | Hybridverschlüsselung (RSA + AES) einsetzen               |
| Entschlüsselung schlägt fehl   | Falscher Schlüssel oder manipulierte Daten        | Schlüssel, Nonce und Dateien auf Korrektheit prüfen       |

---

## Nächste Schritte

- [🔗 `cryptography`-Dokumentation](https://cryptography.io/en/latest/)
- [🔗 Python Verschlüsselung Best Practices (pyca/cryptography)](https://cryptography.io/en/latest/)  
  Umfassende und gepflegte Bibliothek und Dokumentation für sichere Kryptografie in Python.
- [🔗 Hybridverschlüsselung in TLS (Cloudflare)](https://www.cloudflare.com/learning/ssl/how-does-public-key-encryption-work/)

---

**🎉 Fertig!**

Du kannst jetzt:

✅ **Hybridverschlüsselung** in Python umsetzen.

✅ **RSA** für den Schlüsselaustausch und **AES** für die Daten nutzen.

✅ **Sichere Verschlüsselung** wie in TLS/SSL nachbauen.

**Frage:** Möchtest du das Ganze jetzt in **Bash** sehen oder ein **realistisches Beispiel** mit Dateiverschlüsselung? 🐧

---

**Zusätzlicher Tipp:** Für größere Dateien und Streams empfiehlt sich die Nutzung von Streaming-Cipher-APIs oder der Verschlüsselung in Blöcken.

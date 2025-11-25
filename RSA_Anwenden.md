# 🔒 Nachrichten mit RSA verschlüsseln & entschlüsseln

- **Ziel:** Eine Nachricht mit dem **öffentlichen Schlüssel** verschlüsseln und mit dem **privaten Schlüssel** entschlüsseln.
- **Zielgruppe:** Einsteiger:innen, Entwickler:innen, Lehrkräfte.
- **Motivation:** In **10 Minuten** lernst du, wie RSA **praktisch** für sichere Kommunikation genutzt wird!

---

## ⚠️ WICHTIGE HINWEISE

- **Nur für Lernzwecke:** Kleine Schlüssel dienen nur zur Demonstration und sind **nicht sicher**!
- **Sichere Praxis:** Verwende in der Realität immer **mindestens 2048 Bit**, besser 3072 oder mehr.
- **OpenSSL-Version:** Anleitung gilt für **OpenSSL 1.1.1+**.
- **Moderne Befehle:** `openssl genpkey` wird für neue RSA-Schlüsselerzeugung empfohlen, `genrsa` ist veraltet.

💡 **Tipp für Lehrkräfte:**

> Zeige den Unterschied zwischen **symmetrischer** (z. B. AES) und **asymmetrischer** Verschlüsselung (RSA) im Unterricht. Nutze [CyberChef](https://gchq.github.io/CyberChef/) für interaktive Beispiele.

---

## Nachricht vorbereiten

### Schritt 1: Eine einfache Textdatei erstellen

```bash
echo "Hallo DOITPi! Dies ist eine geheime Nachricht." > nachricht.txt
```

---

## Nachricht mit dem öffentlichen Schlüssel verschlüsseln

### Schritt 2: Verschlüsseln mit OpenSSL

```bash
# Nachricht verschlüsseln
openssl pkeyutl -encrypt -pubin -inkey public_key.pem -in nachricht.txt -out verschluesselt.bin

# Hinweis: Alternativ kann auch rsa-util verwendet werden, wobei rsautl als veraltet gilt.
```

- **`-encrypt`:** Verschlüsselt mit dem öffentlichen Schlüssel.
- **`-pubin`:** Gibt an, dass eine öffentliche Schlüsseldatei verwendet wird. `public_key.pem`.
- **`-in nachricht.txt`:** Die zu verschlüsselnde Datei.
- **`-out verschluesselt.bin`:** Ausgabe der verschlüsselten Nachricht.

💡 **Hinweis:**

> Die verschlüsselte Nachricht (`verschluesselt.bin`) ist **binär** und nicht lesbar!

---

## Verschlüsselte Nachricht anzeigen

### Schritt 3: Binäre Ausgabe betrachten

```bash
# Binäre Ausgabe als Hex-Dump anzeigen
hexdump -C verschluesselt.bin
```

**Beispielausgabe:**

```txt
00000000  4a 0f 2b 1a 3e 5c 7d 9f  a1 b2 c3 d4 e5 f6 07 18  |J.+.>\}.........|
00000010  29 3a 4b 5c 6d 7e 8f 90  a1 b2 c3 d4 e5 f6 07 18  |):K\m~.........|
```

> **Warum binär?** RSA verschlüsselt **Bytes**, nicht Text – daher ist die Ausgabe nicht lesbar.

---

## Nachricht mit dem privaten Schlüssel entschlüsseln

### Schritt 4: Entschlüsseln mit OpenSSL

```bash
# Nachricht entschlüsseln
openssl pkeyutl -decrypt -inkey private_key.pem -in verschluesselt.bin -out entschluesselt.txt
```

- **`-decrypt`:** Entschlüsselt die Nachricht.
- **`-inkey private_key.pem`:** Nutzt den **privaten Schlüssel**.
- **`-in verschluesselt.bin`:** Die verschlüsselte Datei.
- **`-out entschluesselt.txt`:** Ausgabe der entschlüsselten Nachricht.

### Schritt 5: Entschlüsselte Nachricht anzeigen

```bash
cat entschluesselt.txt
```

**Beispielausgabe:**

```txt
Hallo DOITPi! Dies ist eine geheime Nachricht.
```

---

## FAQ & Fehlerbehebung

| **Problem**                     | **Lösung**                                                                 |
|---------------------------------|-----------------------------------------------------------------------------|
| `Error loading private key`     | Berechtigungen prüfen: `chmod 600 private_key.pem`.                       |
| `Data too large`                | Nachricht ist zu lang – für große Daten **Hybridverschlüsselung** (z. B. RSA + AES) nutzen. |
| `Bad decrypt`                   | Falscher Schlüssel oder beschädigte Datei.                               |
| `Could not open file or uri for loading private key of public key` | - Prüfe Dateipfad und Dateinamen        |
|                                 | - Generiere öffentlichen Schlüssel mit `openssl rsa -pubout`               |
|                                 | - Stelle sicher, dass `-pubin` bei `pkeyutl` angegeben wird                |
|                                 | - Datei muss PEM-Format mit korrektem Header haben                         |

---

## Warum RSA allein nicht für große Daten geeignet ist

| **Problem**                     | **Lösung**                                                                 |
|---------------------------------|-----------------------------------------------------------------------------|
| RSA ist langsam für große Daten | Nutze Hybridverschlüsselung: RSA verschlüsselt nur den AES-Schlüssel. |
| Datenlänge begrenzt               | Maximal ca. 256 Bytes bei 2048 Bit mit Padding. |

💡 **Praxis-Tipp:**

> RSA wird in der Praxis fast ausschließlich zum sicheren Austausch symmetrischer Schlüssel (z. B. AES) genutzt

---

## Nächste Schritte

- [🔗 RSA in der Praxis: TLS/SSL (Mozilla Wiki)](https://wiki.mozilla.org/Security/Server_Side_TLS)
- [🔗 CyberChef: RSA online testen](https://gchq.github.io/CyberChef/#recipe=RSA_Encrypt())
- [🔗 OpenSSL Public Key Encryption Tutorial (metaschool)](https://metaschool.so/articles/public-key-cryptography-explained/)

---

**🎉 Fertig!**

Du hast jetzt:

✅ Eine Nachricht mit **RSA verschlüsselt**.

✅ Die Nachricht mit dem **privaten Schlüssel entschlüsselt**.

✅ Verstanden, warum RSA **nicht für große Daten** genutzt wird.

**Frage:** Möchtest du sehen, wie man **Hybridverschlüsselung (RSA + AES)** umsetzt? 🔒

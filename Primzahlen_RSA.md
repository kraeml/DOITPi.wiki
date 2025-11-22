# 🔍 Primzahlauswahl für RSA: Sicherheit & Praxis

**Warum sind Primzahlen so wichtig?**

RSA basiert auf der **Schwierigkeit, große Zahlen zu faktorisieren**. Die Sicherheit hängt direkt von der **Größe und Qualität** der gewählten Primzahlen $p$ und $q$ ab.

---

## Anforderungen an sichere Primzahlen

| **Kriterium**               | **Erklärung**                                                                 | **Beispiel (unsicher!)**       |
|-----------------------------|-----------------------------------------------------------------------------|--------------------------------|
| **Groß genug**              | Mindestens **1024 Bit** (empfohlen: **2048 Bit+**).                        | $p=61$ (zu klein!)             |
| **Zufällig gewählt**        | Keine vorhersagbaren Muster (z. B. aufeinanderfolgende Primzahlen).       | $p=101$, $q=103$ (schwach)    |
| **Stark (Strong Primes)**   | Erfüllen zusätzliche Bedingungen, z. B.:<br>• $(p-1)/2$ und $(q-1)/2$ sind auch Primzahlen. | $p=23$, $q=47$ (stark)        |
| **Nicht zu nah beieinander** | Vermeide $p \approx q$, sonst ist $n$ anfällig für **Fermat-Faktorisierung**. | $p=1009$, $q=1013$ (riskant)  |

💡 **Tipp für die Praxis:**

> Nutze **OpenSSL**, um sichere Primzahlen zu generieren:
>
> ```bash
> openssl prime -generate -bits 1024
> ```

---

## Typische Fehler & Angriffe

| **Fehler**                     | **Risiko**                                                                 | **Lösung**                                  |
|--------------------------------|----------------------------------------------------------------------------|--------------------------------------------|
| **Zu kleine Primzahlen**       | $n$ kann schnell faktorisiert werden (z. B. mit [FactorDB](http://factordb.com)). | Mindestens **2048 Bit** verwenden.       |
| **Primzahlen zu ähnlich**     | **Fermat-Angriff**: $n = p \times q$ mit $p \approx q$ ist leichter zu knacken. | $p$ und $q$ sollten **weit auseinander** liegen. |
| **Schwache Zufallsquelle**    | Vorhersagbare Primzahlen (z. B. in Embedded-Systemen).                  | **Hardware-RNG** nutzen (z. B. `/dev/random` auf Linux). |

⚠️ **Warnung:**

> **Nie selbst Primzahlen "erfinden"** – immer **kryptografisch sichere Bibliotheken** wie OpenSSL oder `ssh-keygen` verwenden!

---

## Beispiel: Sichere Primzahlen generieren (OpenSSL)

```bash
# Zwei starke 1024-Bit-Primzahlen generieren
openssl prime -generate -bits 1024 -safe > p.txt
openssl prime -generate -bits 1024 -safe > q.txt

# n berechnen (für RSA)
p=$(cat p.txt)
q=$(cat q.txt)
n=$( echo "$p * $q" | bc  )
echo "n = $n"
```

📌 **Hinweis:**

`-safe` erzwingt **starke Primzahlen** (erfüllt die Bedingungen aus 1.1).

---

## Primzahlen in der Praxis: SSH & TLS

- **SSH-Host-Schlüssel:** Standardmäßig 2048-Bit-RSA (seit OpenSSH 7.0), empfohlen werden heute jedoch eher 3072 Bit oder mehr. Moderne Alternativen wie Ed25519 bieten bei kürzeren Schlüsseln vergleichbare Sicherheit und bessere Performance. Ältere und schwächere Algorithmen wie DSA oder RSA unter 2048 Bit sind unsicher und werden nicht mehr empfohlen.

  ```bash
  sudo ssh-keygen -l -f /etc/ssh/ssh_host_rsa_key.pub
  3072 SHA256:6uoT6O6qHQWEgeyhdeO6WH0IbkT7AFW6QXqSmgQ4D+4 root@doitpi (RSA)
  ```

- **TLS-Zertifikate:** Setzen weitgehend auf **RSA 2048 Bit oder größer** sowie auf **elliptische Kurven (ECDSA)**, die hohe Sicherheit bei geringerer Schlüssellänge bieten und in aktuellen TLS-Implementierungen bevorzugt werden.

---

## Vertiefung: Warum $(p-1)/2$ prim sein sollte

- **Hintergrund:** Verhindert Angriffe mit **[Pollard's p-1-Algorithmus](https://en.wikipedia.org/wiki/Pollard%27s_p_%E2%88%92_1_algorithm)**.
- **Beispiel:**
  - $p=23$ (stark), weil $(23-1)/2 = 11$ (prim).
  - $p=97$ (schwach), weil $(97-1)/2 = 48$ (nicht prim).

---

## 🎓 Für Lehrkräfte: Primzahlen im Unterricht

- **Experiment:** Lasst Schüler:innen mit [FactorDB](http://factordb.com) kleine RSA-Schlüssel knacken (z. B. $n=143$).
- **Diskussion:** Warum sind **große Primzahlen** in der Kryptografie unverzichtbar?
- **Projekt:** Eigenen **RSA-Demo-Schlüssel** mit OpenSSL generieren und Nachrichten verschlüsseln.

---

**🚀 Fazit:**

- Sichere, zufällig gewählte Primzahlen sind das Fundament von RSA.
- **Niemals manuell wählen**, sondern zuverlässige Tools wie OpenSSL oder `ssh-keygen` verwenden.
- Heute gilt mindestens **2048 Bit** als sicherer Standard, mit Tendenz zu längeren Schlüsseln für höhere Sicherheit.

**Frage:** Möchtest du ein **Live-Beispiel** sehen, wie man mit OpenSSL Primzahlen generiert und $n$ berechnet? 🔢

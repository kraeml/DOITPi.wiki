
# 🔍 Reguläre Ausdrücke – Kompaktwissen

---

## 🎯 Lernziele & Zielgruppe

- **Ziel**: Du lernst, wie du **reguläre Ausdrücke** (RegEx) in Linux und Skriptsprachen einsetzt – von den Grundlagen bis zu erweiterten Mustern. Du wirst **grep**, **egrep** und **fgrep** sicher beherrschen und Textmuster in Dateien, Logs und Skripten effizient durchsuchen und manipulieren.
- **Zielgruppe**: Linux-Einsteiger:innen, Systemadministrator:innen, Entwickler:innen und Lehrkräfte, die Textverarbeitung und Automatisierung optimieren wollen.

---

## 📌 Grundlagen: Was sind reguläre Ausdrücke?

Reguläre Ausdrücke sind **mächtige Werkzeuge**, um Textmuster präzise zu beschreiben und zu verarbeiten. Sie ermöglichen nicht nur einfache Suchmuster, sondern bieten erweiterte Funktionen wie Zeichenklassen, Wiederholungen und Verankerungen – etwa mit `^` für den Zeilenanfang oder `$` für das Zeilenende. Mit regulären Ausdrücken kannst du effizient Text durchsuchen, filtern und manipulieren, sei es in Dateien, Logs oder Skripten. Besonders nützlich sind sie in Kombination mit Linux-Tools wie `grep`, das dir hilft, komplexe Suchanfragen in Sekunden zu lösen. **Probiere es aus und entdecke, wie viel Zeit und Mühe du sparen kannst!**

**Möchtest du mehr lernen?** Besuche die [detaillierte Anleitung mit praktischen Beispielen, Übungen und Hintergrundwissen](https://kraeml.codeberg.page/LinuxEssentialsPages/07%20Regul%C3%A4re%20Ausdr%C3%BCcke/) und entdecke, wie du reguläre Ausdrücke optimal nutzen kannst!

---

### 🔤 Wichtige Bausteine

| **Symbol**  | **Bedeutung**                                                                 | **Beispiel**               | **Passt auf**                     |
|-------------|------------------------------------------------------------------------------|----------------------------|-----------------------------------|
| `.`         | **Ein beliebiges Zeichen** (außer Zeilenumbruch)                            | `a.c`                     | `abc`, `a/c`, `a1c`              |
| `^`         | **Anfang einer Zeile**                                                      | `^Hallo`                  | Zeilen, die mit "Hallo" beginnen |
| `$`         | **Ende einer Zeile**                                                        | `Welt$`                   | Zeilen, die mit "Welt" enden     |
| `*`         | **Beliebig viele Wiederholungen** des vorherigen Zeichens (inkl. 0)          | `ab*c`                    | `ac`, `abc`, `abbc`              |
| `[abc]`     | **Zeichenklasse**: Eines der Zeichen `a`, `b` oder `c`                     | `[aeiou]`                 | Jeder Vokal                       |
| `[^abc]`    | **Negierte Zeichenklasse**: Keines der Zeichen `a`, `b` oder `c`           | `[^0-9]`                  | Keine Ziffer                       |
| `\`         | **Maskiert Sonderzeichen** (z. B. `\.`, `\*`)                              | `a\.b`                    | `a.b` (nicht `acb`)               |

---

### 💡 Wichtige Hinweise

- **Zeilenorientierung**: Reguläre Ausdrücke arbeiten standardmäßig **zeilenweise** – `.*` erfasst nicht Zeilenumbrüche, da der Punkt nicht auf den Zeilentrenner (`\n`) passt.
- **Anker**: `^` und `$` sind **unsichtbare Anker** für Zeilenanfang/-ende.
- **Gierige Operatoren**: `*`, `+` und `?` sind standardmäßig **gierig** – sie erfassen so viel Text wie möglich.

**Vertiefe dein Wissen!** Die [detaillierte Anleitung mit weiteren Beispielen und Übungen](https://kraeml.codeberg.page/LinuxEssentialsPages/07%20Regul%C3%A4re%20Ausdr%C3%BCcke/#71-regulare-ausdrucke-die-grundlagen) hilft dir, reguläre Ausdrücke noch besser zu verstehen und anzuwenden.

---

## 🛠️ Erweiterte RegEx-Features

Moderne Tools (z. B. **Perl, Python, GNU grep**) unterstützen zusätzliche Funktionen:

| **Symbol**  | **Bedeutung**                                                                 | **Beispiel**               |
|-------------|------------------------------------------------------------------------------|----------------------------|
| `\<`, `\>`  | **Wortgrenzen** (Anfang/Ende eines Wortes)                                  | `\<Hallo\>`                |
| `( )`       | **Gruppierung** von Mustern                                                  | `(ab)*`                    |
| `\|`        | **Alternative**: Entweder Muster A **oder** Muster B                         | `Hallo\|Hi`                |
| `?`         | **Optional**: Das vorherige Zeichen kommt **0- oder 1-mal** vor             | `colou?r`                  |
| `+`         | **Mindestens einmal**: Das vorherige Zeichen kommt **1- oder öfter** vor     | `a+b`                      |
| `{n,m}`     | **Wiederholung**: Mindestens `n`-mal, höchstens `m`-mal                     | `a{2,4}`                   |
| `\1`, `\2` | **Rückreferenz**: Verweis auf eine vorherige Gruppe                         | `(ab)\1` passt auf `abab` |

**Entdecke die Möglichkeiten!** Im [detaillierten Abschnitt zu erweiterten Features](https://kraeml.codeberg.page/LinuxEssentialsPages/07%20Regul%C3%A4re%20Ausdr%C3%BCcke/#72-regulare-ausdrucke-extras) findest du praktische Beispiele, Tipps und eine Übersicht, welche Tools welche Erweiterungen unterstützen.

---

## 🔎 grep & Co.: Praktische Anwendung

### 📌 Grundlegende Befehle

| **Befehl**  | **Beschreibung**                                                                 | **Beispiel**                                                                 |
|-------------|---------------------------------------------------------------------------------|-----------------------------------------------------------------------------|
| `grep`      | Sucht nach **regulären Ausdrücken** in Dateien.                              | `grep "Frosch" frosch.txt`                                                  |
| `egrep`     | Unterstützt **erweiterte RegEx** (z. B. `+`, `?` ohne Escape).               | `egrep "a{2,3}" datei.txt`                                                 |
| `fgrep`     | Sucht nach **festen Zeichenketten** (keine RegEx).                           | `fgrep "Fehler" logfile.txt`                                                |

**Lerne mit praktischen Beispielen!** Im [detaillierten Abschnitt zu `grep` und seinen Varianten](https://kraeml.codeberg.page/LinuxEssentialsPages/07%20Regul%C3%A4re%20Ausdr%C3%BCcke/#73-dateien-nach-textteilen-durchsuchen-grep) findest du Übungen, Tipps und Tricks, um das volle Potenzial von regulären Ausdrücken auszuschöpfen.

### 💡 Tipps für die Praxis

- **Farben aktivieren**:

  ```bash
  grep --color=auto "Muster" datei.txt
  ```

  Oder dauerhaft in ~/.bashrc (oder ~/.bash_profile):

  ```bash
  export GREP_OPTIONS="--color=auto"
  ```

- **Mehrere Dateien durchsuchen**:

  ```bash
  grep -r "Muster" /pfad/zu/verzeichnis
  ```

- **Zeilen nummerieren**:

  ```bash
  grep -n "Muster" datei.txt
  ```

---

### 📝 Beispiele aus der Praxis

1. **Einfache Suche**:

   ```bash
   grep "Frosch" frosch.txt
   ```

   -> Finde alle Zeilen mit "Frosch".

2. **Genaue Wortsuche**:

   ```bash
   grep "\<Frosch\>" frosch.txt
   ```

   -> Finde nur das **isolierte Wort** "Frosch" (nicht "Froschkönig").

3. **Zeilen mit drei "a"s**:

   ```bash
   grep "a.*a.*a" /usr/share/dict/words
   ```

   -> Finde Wörter wie "aardvark" oder "banana".

4. **Bash-Benutzer in `/etc/passwd`**:

   ```bash
   grep ":.*bash$" /etc/passwd
   ```

   -> Finde alle Benutzer mit Bash als Login-Shell.

---

## ⚠️ Häufige Fallstricke und Lösungen

| **Problem**                          | **Lösung**                                                                 |
|--------------------------------------|----------------------------------------------------------------------------|
| Sonderzeichen werden von der Shell interpretiert | RegEx in **einfache Anführungszeichen** setzen: `grep 'a*b'`             |
| `grep` findet nichts                 | Prüfe Groß-/Kleinschreibung (`grep -i`) oder escape Sonderzeichen.       |
| Performance-Probleme bei großen Dateien | Nutze `fgrep` für feste Zeichenketten oder `LC_ALL=C grep` für Speedup. |

---

## 🎓 Für Lehrkräfte: Didaktische Hinweise

- **Einstieg**: Beginne mit einfachen Mustern wie `.`, `^`, `$` und `[abc]`.
- **Übungen**:
  - Lasse Schüler:innen in `/etc/passwd` nach Benutzern mit `/bin/false` suchen.
  - Analysiere Logdateien (`/var/log/syslog`) mit `grep`.
- **Vertiefung**: Erkläre **Rückreferenzen** (`\1`) und **gierige vs. faule Quantoren** (`*?`).

---

## 📖 Kommandos und Referenzen

|Kommando| Beschreibung | manpage |
|--------|--------------------|---|
| egrep | Sucht in Dateien nach Zeilen mit bestimmtem Inhalt, erweiterte reguläre Ausdrücke erlaubt | grep(1) |
| fgrep | Sucht in Dateien nach Zeilen bestimmten Inhalts, keine regulären Ausdrücke erlaubt | fgrep(1) |
| grep | Sucht in Dateien nach Zeilen mit bestimmtem Inhalt | grep (1) |

---

## 📚 Nächste Schritte

- **Vertiefung**: Lerne **sed** und **awk** für komplexere Textverarbeitung.
- **Praktische Projekte**:
  - Logdatei-Analyse mit `grep` und `sort | uniq -c`.
  - Automatisierte Backups mit `tar` und `grep`-Filtern.
- **Dokumentation**:
  - `man 7 regex`
  - [GNU grep Dokumentation](https://www.gnu.org/software/grep/manual/)

---

**🎉 Fertig!**

Du kannst jetzt **Textmuster präzise suchen, filtern und analysieren** – ein unverzichtbares Werkzeug für Linux und Programmierung! 🚀

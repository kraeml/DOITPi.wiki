# 📁 Linux Essentials: Dateien & Verzeichnisse – Aufzucht und Pflege

- **Ziel**: Du lernst, wie Linux **Dateien und Verzeichnisse** organisiert, wie du sie **benennst, suchst, kopierst und verwaltest** – inklusive typischer Stolperfallen und Profi-Tipps.
- **Zielgruppe**: Einsteiger:innen, Umsteiger:innen von Windows/DOS, Lehrkräfte für Informatik/Grundlagen IT.
- **Motivation**:
  
  *Dateien und Verzeichnisse sind das **Fundament** von Linux. Wer sie beherrscht, versteht Shell, Skripte und Systeme – und vermeidet 90% der typischen Anfängerfehler!*

  📖 **Vertiefung**: [Offizielle Dokumentation zu Dateien & Verzeichnissen](https://kraeml.codeberg.page/LinuxEssentialsPages/06%20Dateien%20Aufzucht%20und%20Pflege/)

***

⚠️ **Kritische Regeln für Dateinamen:**

| **Regel**               | **Beispiel**               | **Konsequenz bei Missachtung**          |
|-------------------------|----------------------------|----------------------------------------|
| **Groß-/Kleinschreibung** | `datei.txt` ≠ `Datei.TXT` | Datei wird **nicht gefunden**!        |
| **Verbotene Zeichen**   | `/`, `Nullbyte` (ASCII 0)  | **Fehler** oder im Extremfall **Sicherheitsrisiko**! (z. B. Nullbyte-Attacken)!|
| **Sonderzeichen**       | Leerzeichen, `!`, `$`     | **Maskierung nötig** (z. B. `"datei mit leerzeichen.txt"`). |
| **Umlaute**             | `äöü.txt`                 | **Probleme auf anderen Systemen** (z. B. Windows). |

💡 **Tipp für Lehrkräfte**:

> *"Nutzen Sie diese Regeln für eine **‘Fehlersuche-Challenge’**: Geben Sie Schüler:innen absichtlich falsche Dateinamen vor und lassen Sie sie debuggen!"*
> *"Nutzen Sie die Übungen am Ende jedes Abschnitts als **Hausaufgaben oder Vertretungsstunden-Material**. Besonders die Aufgaben zu `ls`, `cp` und Suchmustern eignen sich für **praktische Gruppenarbeit**."*

***

## 📌 Dateinamen & Pfade

📖 **Hinweis:** Eine ausführliche Erklärung zu Dateien findest du in der [Dokumentation zu Dateien](https://kraeml.codeberg.page/LinuxEssentialsPages/06%20Dateien%20Aufzucht%20und%20Pflege).

### Dateinamen: Regeln & Best Practices

| **Kategorie**       | **Erlaubt**               | **Problemisch**          | **Verbotene Zeichen** |
|----------------------|---------------------------|--------------------------|-----------------------|
| **Basiszeichen**     | `A-Z`, `a-z`, `0-9`, `_`, `-` | Leerzeichen (ohne Maskierung) | `/`, `Nullbyte` (ASCII 0) |
| **Sonderzeichen**   | `.`, `+`, `~`             | `!`, `$`, `&` (Shell-Metazeichen) | – |
| **Umlaute**          | –                         | `äöüÄÖÜß` (Plattformabhängig) | – |

⚠️ **Warnung:**
> *"Verwende **nie** Leerzeichen oder Umlaute in Dateinamen für **Skripte oder Systemdateien** – sie können in `cron`-Jobs oder Backups zu Fehlern führen und sind schwer zu debuggen!"*

💡 **Best Practice**:

```bash
# Gut:
projekt_notizen_2025.txt
# Schlecht:
Meine Notizen (2025)!.txt
```

⚠️ **Achtung**:

- **Länge**: Theoretisch bis zu 255 Zeichen, aber **14 Zeichen** oder weniger sichern Kompatibilität mit sehr alten Systemen (z. B. FAT16).
- **Versteckte Dateien**: Beginnt der Name mit `.` (z. B. `.bashrc`), wird die Datei in `ls` standardmäßig **nicht angezeigt**.
- **Praktische Tipps**:
  - Verwende **keine Umlaute** in Dateinamen, wenn die Datei auf anderen Systemen (z. B. Windows) genutzt werden soll.
  - Tools wie `convmv` helfen, falsch kodierte Dateinamen zu reparieren.

📖 **Hinweis:** Eine ausführliche Erklärung zu Datei- und Pfadnamen findest du in der [Dokumentation zu Datei und Pfadnamen](https://kraeml.codeberg.page/LinuxEssentialsPages/06%20Dateien%20Aufzucht%20und%20Pflege/#61-datei-undpfadnamen)].

***

### Verzeichnisse: Die Baumstruktur

- **Wurzelverzeichnis**: `/` – Der Startpunkt aller Pfade.
- **Absolute Pfade**: Beginnt mit `/` (z. B. `/home/benutzer/dokumente`).
- **Relative Pfade**: Bezieht sich auf das **aktuelle Verzeichnis** (z. B. `dokumente/brief.txt`).
- **Spezialzeichen**:
  - `.` = Aktuelles Verzeichnis
  - `..` = Übergeordnetes Verzeichnis
  - `~` = Heimatverzeichnis des Benutzers (z. B. `/home/benutzer`).

💡 **Beispiel:**

```bash
# Absolute Pfade
cd /var/log

# Relative Pfade
cd ../downloads  # Wechselt von z. B. ~/dokumente zu ~/downloads
```

📖 **Hinweis:** Eine ausführliche Erklärung zu relativen und Absoluten Pfade findest du in der [Dokumentation zu Absolute und relative Pfadnamen](https://kraeml.codeberg.page/LinuxEssentialsPages/06%20Dateien%20Aufzucht%20und%20Pflege/#613-absolute-und-relative-pfadnamen)].

***

### Verzeichnisse wechseln: `cd` & Tricks

| **Befehl**       | **Beispiel**            | **Erklärung**                          | **Typischer Fehler**               |
|-------------------|-------------------------|----------------------------------------|------------------------------------|
| `cd <verz>`       | `cd bilder`             | Wechselt ins Verzeichnis `bilder`.     | `cd bilder/` funktioniert auch, der `/` ist optional und harmlos |
| `cd`              | `cd`                    | Springt ins **Heimatverzeichnis**.     | –                                  |
| `cd -`            | `cd -`                  | Wechselt zum **letzten Verzeichnis**.  | Vergisst, dass `-` ein Argument ist! |
| `cd ~benutzer`    | `cd ~anna`              | Wechselt ins Heimatverzeichnis von `anna`. | Benötigt **Leserechte**!          |

💡 **Profi-Tipp:**
> *"Kombiniere `cd` mit **Tab-Vervollständigung**: Tippe `cd /u` + `Tab` → Linux schlägt `/usr/` vor!"*

***

💡 **Tipp:**
> *"Nutze `cd ~` für schnellen Sprung ins Heimatverzeichnis – auch von anderen Orten aus!"*

📖 **Hinweis:** Eine ausführliche Erklärung zu Kommandos für Verzeichnisse findest du in der [Dokumentation zu Kommandos für Verzeichnisse](https://kraeml.codeberg.page/LinuxEssentialsPages/06%20Dateien%20Aufzucht%20und%20Pflege/#62-kommandos-fur-verzeichnisse)

***

### Verzeichnisse auflisten: `ls`

| **Option** | **Beispiel**       | **Ergebnis**                                  |
|------------|---------------------|----------------------------------------------|
| `-a`       | `ls -a`             | Zeigt **alle Dateien** (inkl. versteckte).   |
| `-l`       | `ls -l`             | **Detaillierte Liste** (Rechte, Größe, Datum).|
| `-F`       | `ls -F`             | Fügt **Typ-Kennzeichen** hinzu (z. B. `/` für Verzeichnisse). |
| `-d`       | `ls -d bilder`      | Zeigt Infos zum **Verzeichnis selbst** (nicht dessen Inhalt). |

📌 **Ausgabe von `ls -l` entschlüsselt:**

```bash
-rw-r--r-- 1 benutzer gruppe 4711 Oct 4 11:11 datei.txt
```

- `-rw-r--r--`: **Zugriffsrechte** (Lesen/Schreiben für Besitzer, Gruppe, Andere).
- `1`: Anzahl der **Hardlinks**.
- `benutzer`: **Besitzer** der Datei.
- `gruppe`: **Gruppe** der Datei.
- `4711`: **Größe in Bytes**.
- `Oct 4 11:11`: **Letzte Änderung**.

⚠️ **Warnung:**
> *"Verwende `ls -l` nie in Skripten, um Dateiinformationen zu parsen – die Ausgabe ist **sprachabhängig**! Nutze stattdessen `stat` oder `find`."*

### 🔍 Mehr zu `ls` – Der Schlüssel zur Verzeichnis-Herrschaft

📌 **Entdecke alle Geheimnisse von `ls`** – von **Farbcodierung** über **versteckte Dateien** bis zu **Profi-Tricks** wie `-d` oder `--sort=size`:
👉 **[Hier klicken: `ls` meistern – mit Übungen & Tipps!](https://kraeml.codeberg.page/LinuxEssentialsPages/06%20Dateien%20Aufzucht%20und%20Pflege/#622-dateien-und-verzeichnisse-auflisten-ls)**

**Warum lohnt es sich?**

- **Versteckte Dateien** sichtbar machen (`ls -a`)
- **Größen sortieren** (`ls -lS`) – perfekt für **Speicherplatz-Analysen**
- **Farben verstehen** – warum ist `ausfuehrbar.sh` grün?
- **Praktische Übungen** für Lehrkräfte & Einsteiger

💡 **Profi-Tipp:**
> *"Kombiniere `ls` mit `grep`, um gezielt nach Dateien zu suchen:*

```bash
ls -l | grep "\.conf$"  # Zeigt alle Konfigurationsdateien
```

***

### 📂 Verzeichnisse erstellen & löschen – Dein Werkzeugkasten für Ordnung

| **Befehl**       | **Beispiel**               | **Erklärung**                          | **Typischer Fehler**               |
|-------------------|----------------------------|----------------------------------------|------------------------------------|
| `mkdir`           | `mkdir projekte`           | Erstellt Verzeichnis `projekte`.       | Vergisst Leerzeichen zu maskieren: `mkdir mein projekt` → **Fehler!** |
| `mkdir -p`        | `mkdir -p a/b/c`           | Erstellt **verschachtelte** Verzeichnisse. | Existiert `a/` nicht, schlägt `mkdir b/c` fehl – **immer `-p` nutzen!** |
| `rmdir`           | `rmdir leeres_verz`        | Löscht **leere** Verzeichnisse.        | Scheitert, wenn Verzeichnis **nicht leer** ist. |
| `rmdir -p`        | `rmdir -p a/b/c`           | Löscht **alle leeren Elternverzeichnisse**. | Löscht **nur leere** Verzeichnisse – nutze `rm -r` für volle Ordner! |

***

#### 💡 Übung für Lehrkräfte & Einsteiger:innen

> *"Erstelle mit **einem Befehl** eine Jahresstruktur für ein Schulprojekt:*

```bash
mkdir -p schuljahr_2025/{mathe,physik,informatik}/{tests,hausaufgaben}
```

**Warum das cool ist?**

- Trainiert **verschachtelte Verzeichnisse** (`-p`).
- Zeigt **geschweifte Klammern** `{a,b}` in Aktion.
- Perfekt für **Gruppenarbeit** (z. B. jedes Fach = ein Team)."

***

#### 🚀 Vertiefung: Alles über `mkdir` & `rmdir` – mit Übungen & Tricks

📌 **Entdecke hier:**

- **Wie du `mkdir` mit `touch` kombinierst**, um **Dateien + Ordner in einem Schritt** zu erstellen.
- **Warum `rmdir` sicherer ist als `rm -r`** – und wann du **trotzdem `rm -r` brauchst**.
- **Praktische Übungen** für den Unterricht (z. B. **"Verzeichnis-Labyrinth"** mit `cd` und `pwd`).

👉 **[Hier klicken: Verzeichnisse meistern – mit Lösungen & Profi-Tipps!](https://kraeml.codeberg.page/LinuxEssentialsPages/06%20Dateien%20Aufzucht%20und%20Pflege/#623-verzeichnisse-anlegen-und-loschen-mkdir-und-rmdir)**

***

#### ⚠️ Wichtig: Die 3 häufigsten Fallstricke

1. **`mkdir mein projekt`**
   → **Fehler!** (Leerzeichen müssen maskiert werden: `mkdir "mein projekt"` oder `mkdir mein\ projekt`).
2. **`rmdir volles_verzeichnis`**
   → **Fehler!** (Nutze `rm -r volles_verzeichnis` – aber **Vorsicht: Das löscht alles unwiederbringlich!**).
3. **`mkdir -p a/b/c` vs. `mkdir a/b/c`**
   → Ohne `-p` **muss `a/` bereits existieren** – sonst gibt’s eine Fehlermeldung!

***

#### 🎓 Für Lehrkräfte: Projektidee "Ordnung im Chaos"

> *"Lasst Schüler:innen ein **‘Verzeichnis-Chaos’** mit 10 zufälligen Dateien und Ordnern erstellen (z. B. `touch datei{1..5}.txt; mkdir -p ordner{1..3}/unterordner`).*

**Aufgabe:**

- Sortiere alle `.txt`-Dateien in einen neuen Ordner `texte/` (**Tipp:** `mv *.txt texte/`).
- Lösche **nur die leeren Ordner** (`rmdir -p ordner*/unterordner`).

**Lernziele:**

- Wildcards (`*`)
- `mv` vs. `rmdir`
- Teamarbeit (Wer findet die eleganteste Lösung?)"

***

## 🔍 Suchmuster: Dateien finden & filtern – Dein Werkzeug für Präzision

📖 **[Alles über Suchmuster: Von Wildcards bis Globbing – mit Übungen!](https://kraeml.codeberg.page/LinuxEssentialsPages/06%20Dateien%20Aufzucht%20und%20Pflege/#63-suchmuster-fur-dateien)**

### Wildcards & Globbing: Muster für Dateien

| **Muster**  | **Beispiel**       | **Passt auf**                          | **Nicht passt auf**          |
|--------------|--------------------|----------------------------------------|------------------------------|
| `*`          | `*.txt`            | `brief.txt`, `notiz.txt`               | `brief.pdf`                  |
| `?`          | `datei?.log`       | `datei1.log`, `dateiA.log`            | `datei10.log`               |
| `[abc]`      | `[aeiou]*.txt`     | `a.txt`, `e.txt`                       | `b.txt`                     |
| `{a,b}`      | `backup_{1,2}.tar` | `backup_1.tar`, `backup_2.tar`        | `backup_3.tar`              |

⚠️ **Achtung**:
> *"`rm *` löscht **alle Dateien** im Verzeichnis – außer versteckte (z. B. `.bashrc`)! Nutze **`rm -i *`** für interaktives Löschen oder **`trash-cli`** für einen Papierkorb!"*

💡 **Übung für Lehrkräfte**:
> *"Lassen Sie Schüler:innen mit **`touch datei{1..5}.txt`** fünf Dateien erstellen und dann mit **`rm datei[2-4].txt`** gezielt löschen – perfekt, um **Muster und Bereiche** zu üben!"*

***
📖 **[Einfache Suchmuster vertiefen: Sternchen, Fragezeichen & Co.](https://kraeml.codeberg.page/LinuxEssentialsPages/06%20Dateien%20Aufzucht%20und%20Pflege/#631-einfache-suchmuster)**

⚠️ **Wichtig**:

- `*` **ignoriert versteckte Dateien** (die mit `.` beginnen) – nutze `.*` oder `ls -a`, um sie sichtbar zu machen.
- **Keine Datei gefunden?** → Das Muster wird **wörtlich** an das Kommando übergeben (z. B. `rm *` löscht ggf. eine Datei namens `*`!).

💡 **Praktische Beispiele**:

```bash
# Alle PNG-Bilder im aktuellen Verzeichnis kopieren:
cp *.png ~/bilder/

# Verzeichnisse für Quartale 2025 erstellen (mit geschweiften Klammern!):
mkdir -p umsatz/2025/q{1,2,3,4}
```

📖 **[Geschweifte Klammern meistern: {a,b} & kartesische Produkte](https://kraeml.codeberg.page/LinuxEssentialsPages/06%20Dateien%20Aufzucht%20und%20Pflege/#633-geschweifte-klammern)**

***

### 📂 Dateien kopieren, verschieben & löschen – sicher & effizient

| **Befehl** | **Beispiel**               | **Erklärung**                          | **Risiko**                     |
|-------------|----------------------------|----------------------------------------|--------------------------------|
| `cp`        | `cp brief.txt archiv/`     | Kopiert `brief.txt` nach `archiv/`.    | Überschreibt **ohne Warnung**! |
| `cp -i`     | `cp -i datei1 datei2`      | **Fragt nach**, bevor überschrieben wird. | –                              |
| `mv`        | `mv alt.txt neu.txt`       | **Bennt um** oder **verschiebt**.      | **Kein Backup** bei Überschreiben! |
| `rm`        | `rm unnoetig.txt`          | **Löscht unwiederbringlich!**          | **Kein Papierkorb standardmäßig!** Nutze `trash-cli` für einen Papierkorb. |

💡 **Sichere Alternativen**:

```bash
# Kopieren mit Fortschrittsbalken (ideal für große Dateien!):
rsync -avh --progress brief.txt archiv/

# Löschen mit Papierkorb (installiere `trash-cli`):
trash-put unnoetig.txt
```

⚠️ **Achtung bei `rm`**:
> *"Es gibt **keinen Papierkorb**! Gelöschte Dateien sind **weg** – außer du nutzt Tools wie **`trash-cli`** oder **`rm -i`** für interaktives Löschen!"

💡 **Tipp für Skripte**:
> *"Nutze **`cp -v`** (verbose), um **Kopiervorgänge zu protokollieren** – ideal für Logdateien oder Automatisierungen. Bei komplexeren Sicherungen sind werkzeugspezifische Optionen wie `rsync` empfehlenswert."*

***

## ❓ FAQ & Fehlerbehebung

| **Problem**                          | **Ursache**                     | **Lösung**                                  | **Prävention**                     |
|--------------------------------------|---------------------------------|---------------------------------------------|-----------------------------------|
| `rmdir: Verzeichnis nicht leer`      | Enthält Dateien/Unterverzeichnisse. | `rm -r verzeichnis` (rekursiv löschen).    | `tree verzeichnis` vor dem Löschen prüfen. |
| `cp: Ziel ist ein Verzeichnis`       | Ziel ist ein Verzeichnis, kein Dateiname. | `cp a.txt b/neu.txt` (expliziter Name).    | Nutze `cp -i` für interaktive Abfrage. |
| `ls` zeigt keine Farben              | Terminal unterstützt keine Farben. | `ls --color=auto` oder `alias ls='ls --color=auto'` in `~/.bashrc`. | Prüfe `$LS_COLORS` mit `echo $LS_COLORS`. |
| Dateinamen mit Leerzeichen          | Shell interpretiert Leerzeichen als Trennzeichen. | Maskiere mit `"` oder `\` (z. B. `rm "meine datei.txt"`). | Vermeide Leerzeichen in Skripten! |

💡 **Debugging-Tipp**:
> *"Nutze `strace` für tiefgehende Einblicke (z. B. `strace ls -l`), um zu sehen, **welche Systemaufrufe** ein Kommando ausführt!"*

***

## 🎓 Für Lehrkräfte: Unterrichtsideen

- **Praktische Übung**:
  > *"Lassen Sie Schüler:innen mit `touch`, `mkdir` und `ls` eine **Mini-Website-Struktur** erstellen (z. B. `index.html`, `bilder/`, `styles/`) – ideal für **fächerübergreifenden Unterricht** (Informatik + Mediengestaltung)."*
- **Vertiefung**:
  > *"Thema **Zugriffsrechte**: Nutzen Sie `chmod` und `chown`, um **Gruppenprojekte** zu simulieren (z. B. `chmod 750 projekt/` für Teamzugriff)."*

***

## [Kommandos in diesem Kapitel](https://kraeml.codeberg.page/LinuxEssentialsPages/06%20Dateien%20Aufzucht%20und%20Pflege/#65-kommandos-in-diesem-kapitel)

|Kommando| Beschreibung | manpage |
|--------|--------------------|---|
| cd | Wechselt das aktuelle Arbeitsverzeichnis der Shell | bash(1) |
| convmv | Konvertiert Dateinamen zwischen Zeichenkodierungen | convmv(1) |
| cp | Kopiert Dateien | cp(1) |
| find | Sucht nach Dateien, die bestimmte Kriterien erfüllen | find(1), Info: find |
| less | Zeigt Texte (etwa Handbuchseiten) seitenweise an | less(1) |
| ln | Stellt (”harte“ oder symbolische) Links her | ln(1) |
| locate | Sucht Dateien über ihren Namen in einer Dateinamensdatenbank | locate(1) |
| ls | Listet Dateien oder den Inhalt von Verzeichnissen auf | ls(1) |
| mkdir | Legt neue Verzeichnisse an | mkdir(1) |
| more | Zeigt Textdaten seitenweise an | more(1) |
| mv | Verschiebt Dateien in andere Verzeichnisse oder benennt sie um | mv(1) |
| pwd | Gibt den Namen des aktuellen Arbeitsverzeichnisses aus | pwd(1), bash(1) |
| rm | Löscht Dateien oder Verzeichnisse | rm(1) |
| rmdir | Entfernt (leere) Verzeichnisse | rmdir(1) |
| slocate | Sucht Dateien über ihren Namen in einer Datenbank und beachtet dabei deren Zugriffsrechte | slocate(1) |
| updatedb | Erstellt die Dateinamensdatenbank für locate | updatedb(1) |
| xargs | Konstruiert Kommandozeilen aus seiner Standardeingabe | "xargs(1), Info: find |

***

## 🚀 Nächste Schritte

### Vertiefung

- [Linux Dateisystem-Hierarchie (FHS-Standard)](https://kraeml.codeberg.page/LinuxEssentialsPages/10%20Das%20Dateisystem/)
- [Shell-Skripte für Anfänger](https://wiki.ubuntuusers.de/Shell/Bash-Skripting-Guide_f%C3%BCr_Anf%C3%A4nger/)

### Praktische Anwendung

- **DOITPi-Bezug**:
  > *"Nutze diese Kommandos in **ROS2-Projekten** (z. B. Logdateien mit `tail -f` überwachen) oder **Node-RED-Flows** (Dateien als Trigger für Automatisierungen)."*
- **Tools für Fortgeschrittene**:
  - `rsync` (sicheres Kopieren über Netzwerk)
  - `locate`/`updatedb` (schnelle Dateisuche)
  - `inotifywait` (Überwachen von Dateiänderungen in Echtzeit)

### Community & Hilfe

- **Fehler melden** → [Codeberg-Issues](https://codeberg.org/kraeml/LinuxEssentialsPages/issues)

***

**🎉 Fertig!**

Du kannst jetzt **Dateien und Verzeichnisse** wie ein Profi verwalten – das Fundament für **Skripte, Backups und Systemadministration**. 🚀
> *"Übung macht den Meister: Probiere die Kommandos direkt in deinem Terminal aus!"*

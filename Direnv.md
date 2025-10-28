**direnv – Automatische Umgebungen für deine Shell**

Viele Linux- oder Raspberry-Pi-Projekte — ob DevOps-Skripte, IoT-Prototypen oder Softwareentwicklung — benötigen bestimmte Umgebungsvariablen: API-Keys, Pfade, Compiler-Optionen oder Python-Virtual-Environments. Diese manuell jedes Mal zu setzen, ist mühsam und fehleranfällig. Genau hier kommt **direnv** ins Spiel.

**direnv** ist ein kleines, aber geniales Tool, das Umgebungsvariablen *automatisch* verwaltet, sobald du ein bestimmtes Verzeichnis betrittst. Es integriert sich in deine Shell (bash, zsh, fish usw.) und lädt oder entlädt Variablen abhängig davon, wo du dich gerade befindest.

***

### Wie funktioniert das?

Im Prinzip ganz einfach:

1. Du installierst direnv (z. B. mit `sudo apt install direnv`).
2. Du aktivierst es in deiner Shell, typischerweise durch eine Zeile wie:

   ```bash
   eval "$(direnv hook bash)"
   ```

3. In jedem Projektverzeichnis legst du eine Datei **.envrc** an.  
   Darin definierst du, welche Umgebungsvariablen beim Betreten des Verzeichnisses aktiviert werden sollen, zum Beispiel:

   ```bash
   export DATABASE_URL="postgres://user:pass@localhost/db"
   export FLASK_ENV=development
   ```

4. Beim ersten Mal musst du diese Datei erlauben (Sicherheitsfeature):
   ```bash
   direnv allow
   ```

Von da an erledigt direnv alles automatisch. Du wechselst ins Projektverzeichnis – und alle Variablen sind gesetzt. Verlässt du den Ordner, werden sie wieder entfernt.

***

### Warum ist das praktisch für DOITPi?

Gerade bei DevOps- oder IoT-Projekten mit **DOITPi** arbeitest du oft mit mehreren Services, Repositories oder Toolchains. Mit direnv kannst du:

- für jedes Projekt eigene Umgebungsvariablen (z. B. Tokens, Pfade, Docker-Settings) definieren,
- zwischen Entwicklungsumgebungen auf dem Raspberry Pi wechseln, ohne durcheinanderzukommen,
- und deinen Lernenden eine saubere, reproduzierbare Umgebung zeigen – ganz ohne globale Änderungen.

Direnv ist also ein ideales Werkzeug für Unterricht, Workshops oder Prototyping auf DOITPi-Systemen: leichtgewichtig, sicher, nachvollziehbar und sofort einsetzbar.  

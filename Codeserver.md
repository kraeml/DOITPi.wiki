### Was ist Code Server?

**Code Server** ist eine quelloffene Software, mit der sich **Visual Studio Code (VS Code)** als **Webanwendung** betreiben lässt. Statt den Editor lokal auf deinem Rechner zu installieren, läuft er auf einem **Server** (z. B. einem Raspberry Pi oder in der Cloud) – und du greifst einfach mit dem **Webbrowser** darauf zu.

### Warum ist das spannend?

Besonders in Lernumgebungen oder bei Projekten mit vielen Geräten ist das praktisch:  
Alle Nutzer:innen arbeiten mit **derselben Entwicklungsumgebung**, unabhängig von ihrem Endgerät oder Betriebssystem.  
Du brauchst nur einen Browser – und schon hast du eine vollständige VS Code-Umgebung mit Syntaxhighlighting, Erweiterungen, Terminalzugriff und Git-Integration.

### So funktioniert’s

- **Serverseitig** läuft ein schlanker Webserver mit der VS Code-Instanz.  
- **Clientseitig** öffnest du die URL im Browser.  
- Änderungen werden sofort am Server gespeichert – etwa im Projektverzeichnis deines DOITPi-Systems oder eines anderen Linux-Geräts.  
- Über SSH oder Docker kannst du Code Server sicher betreiben und bei Bedarf automatisch starten.

### Warum Code Server zu DOITPi passt

Für **DOITPi** ist Code Server fast das perfekte Werkzeug:  
- Du nutzt es direkt im Browser – keine manuelle Installation auf dem Raspberry Pi nötig.  
- Lernende können parallel an Projekten tüfteln, Dateien editieren und Skripte ausführen.  
- Lehrkräfte oder Administrator:innen pflegen zentral alle Tools, Extensions und Einstellungen.  
- Es passt ideal zu DevOps-Workflows, weil du CI/CD-Skripte, Container oder IoT-Steuerungen sofort entwickeln und testen kannst.

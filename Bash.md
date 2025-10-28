# Was ist Bash?

Die **Bash**, kurz für *Bourne-again shell*, ist das Standard-Kommandointerpreter-Programm unter Linux. Immer wenn du im Terminal Befehle eintippst – etwa `ls`, `cd` oder `sudo apt install` – wird genau diese Shell aktiv. Sie liest deine Eingaben, interpretiert sie und startet die passenden Programme. Ohne Bash (oder eine vergleichbare Shell) wäre Linux kaum bedienbar, selbst wenn du eine grafische Oberfläche nutzt.

Aber Bash ist mehr als nur ein Werkzeug zum Eintippen von Befehlen. Sie ist auch eine **Skriptsprache**. Das bedeutet, du kannst Befehle in Textdateien schreiben und automatisiert ausführen lassen – etwa um regelmäßig Backups zu erstellen, IoT-Sensoren auszulesen oder Software auf mehreren Raspberry Pis gleichzeitig zu aktualisieren.  

Ein Beispiel:  
```
#!/bin/bash
echo "Starte Backup..."
tar -czf backup.tar.gz /home/pi/projekt
echo "Fertig!"
```

So ein kleines Skript kannst du direkt mit DOITPi verwenden. Es spart Handarbeit und schafft reproduzierbare Abläufe – perfekt für Unterricht, Entwicklung oder Automatisierung. Wer Linux verstehen oder effizient nutzen will, kommt an der Bash nicht vorbei. Sie ist das Schweizer Taschenmesser für alles, was unter der Haube passiert.  

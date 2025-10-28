# Git

Git ist ein **Versionskontrollsystem** – ein Werkzeug, das dir hilft, Quellcode, Konfigurationsdateien oder Dokumentationen sicher zu verwalten. Du kannst damit jederzeit nachvollziehen, **wer wann was geändert hat**, ältere Versionen wiederherstellen und in Teams parallel arbeiten, ohne euch gegenseitig in die Quere zu kommen.

## Warum Git?

Angenommen, du arbeitest an einem Python‑Script auf deinem Raspberry Pi. Du testest neue Ideen, änderst mal hier, mal da – und plötzlich funktioniert nichts mehr. Mit Git kannst du zu einer früheren, funktionierenden Version zurückkehren. Noch besser: Du musst keine chaotischen Dateien wie *main_final_v3.py* oder *backup_alt.py* mehr anlegen – Git erledigt das sauber im Hintergrund.

## Wie funktioniert Git?

Git speichert **Schnappschüsse** deines Projekts. Jedes Mal, wenn du einen Stand sichern willst, führst du einen sogenannten **Commit** durch. Git merkt sich dann nicht die gesamte Datei neu, sondern nur die Unterschiede (Diffs) zum vorherigen Zustand.  

Diese Commits bilden eine **Chronik deiner Arbeit** – du kannst sie wie Checkpoints betrachten. Wechselst du zwischen Ideen oder arbeitest mit anderen zusammen, helfen dir **Branches** (Zweige). Sie erlauben, neue Funktionen auszuprobieren, ohne den Hauptcode zu gefährden.

## Git und Zusammenarbeit

In Schulprojekten, Kursen oder Entwicklungs-Teams wird Git meist zusammen mit Plattformen wie **GitHub**, **GitLab** oder **Gitea** verwendet. Diese Dienste speichern deine Repositories zentral und ermöglichen gemeinsames Arbeiten, Feedback per *Pull Requests* und automatisierte Tests – perfekt für DOITPi-Setups im Unterricht oder Makerspace.

## Git auf dem Raspberry Pi

Mit DOITPi hast du alles Nötige bereits an Bord: Git, Python, Docker und Automatisierungs-Tools. Du kannst sofort loslegen, lokale Projekte versionieren und sie später mit Online-Repositories synchronisieren. Git ist damit ein unverzichtbares Werkzeug in jeder modernen DevOps- oder IoT-Umgebung – gerade auf dem Pi.

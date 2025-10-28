**pyenv – Werkzeug für Python-Versionen ohne Chaos**

Wer schon einmal mit Python gearbeitet hat, kennt das Problem: Auf einem System sind mehrere Projekte installiert, und jedes will eine andere Python-Version. Das klassische Linux-Paketmanagement kann dabei schnell an Grenzen stoßen. Genau hier kommt *pyenv* ins Spiel.  

*pyenv* ist ein leichtgewichtiges Tool, mit dem du mehrere Python-Versionen parallel auf einem System installieren und unkompliziert zwischen ihnen wechseln kannst – ganz ohne Root-Rechte oder Eingriffe ins System-Python. Ideal also für alle, die mit Python experimentieren oder Projekte sauber voneinander trennen wollen.  

In der Praxis funktioniert das so:  
- Du installierst *pyenv* mit einem einfachen Skript oder über dein bevorzugtes Paketmanagement.  
- Anschließend kannst du beliebige Python-Versionen nachladen, von historischen bis zu den neuesten Releases – ganz ohne Konflikte.  
- Mit einem einzigen Befehl legst du die „globale“ Python-Version fest oder definierst pro Projektverzeichnis eine eigene Umgebung.  

Typischer Workflow auf einem Raspberry Pi mit DOITPi könnte so aussehen:  
1. *pyenv install 3.12.3*  
2. *pyenv global 3.12.3* – um systemweit diese Version zu verwenden  
3. Oder *pyenv local 3.10.13* – um im Projekt-Ordner eine ältere Version zu aktivieren  

Da *pyenv* jede Version in einem eigenen Verzeichnis verwaltet, lassen sich auch Beta- oder Testversionen gefahrlos ausprobieren. Es ergänzt sich hervorragend mit Tools wie *pipenv* oder *poetry*, wenn du zusätzlich virtuelle Umgebungen verwalten möchtest.  

Gerade im Rahmen von DOITPi bietet sich *pyenv* besonders an:  
- Bildungseinrichtungen können damit Studierende in unterschiedlichen Python-Versionen arbeiten lassen.  
- Entwickler:innen können neue IoT- oder DevOps-Skripte testen, ohne ihr System-Python zu beeinträchtigen.  
- Lernende erhalten eine kontrollierte, nachvollziehbare Umgebung, ideal für Softwareentwicklung oder Experimentieren mit Frameworks wie FastAPI oder CircuitPython.  

Kurz gesagt: *pyenv* ist dein Werkzeugkasten für ein sauberes, flexibles und versionsunabhängiges Python-Setup – perfekt abgestimmt auf die offene, lernfreundliche DevOps- und IoT-Welt von DOITPi.

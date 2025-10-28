# Ansible

Ansible ist ein schlankes, aber ungemein mächtiges Automatisierungswerkzeug, das ursprünglich aus der Linux- und DevOps-Welt stammt. Die Grundidee: Anstatt dutzende Raspberry Pis oder Server manuell einzurichten, beschreibt man einmal **zustandsorientiert**, wie ein System aussehen soll – und Ansible erledigt den Rest.  

Du schreibst dazu einfache Textdateien in YAML, sogenannte *Playbooks*. Darin steht zum Beispiel: 

- Welche Pakete sollen installiert sein  
- Welche Dienste sollen laufen  
- Welche Konfigurationsdateien gehören wohin  

Führst du das Playbook aus, verbindet sich Ansible per SSH mit jedem Zielsystem, prüft den Soll-Zustand und richtet ihn bei Bedarf her. So bleibt alles konsistent – selbst wenn du hundert Geräte hast. Das Tolle: Es braucht keinen speziellen Agenten auf den Zielsystemen.  

Für DOITPi ist das perfekt. Stell dir vor, du hast einen Haufen Raspberry Pis in deinem Kursraum liegen. Statt jeden Pi einzeln per Hand einzurichten, pflegst du ein Ansible-Playbook – und in wenigen Minuten laufen alle Geräte identisch: Docker installiert, Dienste gestartet, Benutzer angelegt, Netzwerk sauber konfiguriert.  

Damit wird Ansible zu einem unsichtbaren Helfer im Hintergrund: einmal definiert, beliebig wiederholbar. Es reduziert die Hemmschwelle zwischen Lernziel und Praxis – genau das, was DOITPi erreichen will.  

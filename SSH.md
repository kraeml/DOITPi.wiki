# SSH

SSH (Secure Shell) ist das Werkzeug der Wahl für einen unkomplizierten, sicheren Fernzugriff auf deinen Raspberry Pi – egal, ob im Unterricht, für Prototypen oder für deine ersten Schritte mit Linux und IoT.[1][3][4][7]

### Was ist SSH?
SSH ist ein Protokoll, das eine verschlüsselte Verbindung zwischen zwei Rechnern im Netzwerk herstellt. Damit kannst du deinen Raspberry Pi bequem von deinem Computer, Laptop oder sogar Smartphone steuern, als würdest du direkt davor sitzen – egal ob im Klassenzimmer, Makerspace oder Home-Office.[3][4][7][1]

### Warum SSH?
Viele Projekte – von Robotik bis hin zu DevOps-Automatisierung – laufen “headless”, also ohne angeschlossenen Monitor, Maus und Tastatur. Mit SSH entfällt das Hantieren mit Hardware: Du loggst dich einfach übers Netzwerk ins Terminal des Raspberry Pi ein. Gerade in Kursen, Lerngruppen oder beim gemeinsamen Entwickeln ist das unschlagbar praktisch.[5][1][3]

### Schritt für Schritt: SSH am Raspberry Pi aktivieren
1. Raspberry Pi ins lokale Netzwerk bringen (Ethernet oder WLAN).[6][7]
2. SSH aktivieren:
    - Im Terminal: `sudo raspi-config` aufrufen, zu “Interfacing Options” gehen und “SSH” aktivieren.[4][7][3][6]
    - Alternativ per Kommandozeile: `sudo systemctl enable ssh && sudo systemctl start ssh`.[3]
3. Standardmäßig lautet der Benutzername “pi” und das Passwort “raspberry”. Ändere unbedingt das Passwort mit `passwd` – gerade im Unterricht oder bei offenem Netzwerk ein Muss![1][4][5]

### Verbindung herstellen
- Unter Linux oder macOS öffne ein Terminal. Der Befehl:
  ```bash
  ssh pi@<IP-Adresse_DES_RASPBERRY>
  ```
  Dann das Passwort eingeben – und los geht’s![7][6]
- Unter Windows empfiehlt sich ein SSH-Client wie PuTTY.[4][5][6]

### Praxistipps
- Für noch mehr Sicherheit melde dich mit SSH-Schlüsseln statt mit Passwort an. Einmal eingerichtet, genügt dein Schlüssel – und dein Raspberry Pi ist immun gegen Brute-Force-Angriffe.[3]
- Zwei-Faktor-Authentifizierung (2FA), wie Kofler sie empfiehlt, ist eine elegante Zusatzsicherung: Nach der Passwort-Eingabe akzeptiert der Raspberry Pi erst ein Einmal-Passwort (OTP) von einer Handy-App wie Authy oder Google Authenticator.[2]
- Mit Tools wie Fail2ban kannst du automatisiert Angriffe nach mehreren Fehlversuchen blockieren.[2]

### Kurz und knapp: Mit SSH & DOITPi ins Projekt starten!
SSH ist der Schlüssel dazu, DOITPi und moderne Raspberry-Pi-Projekte effizient, sicher und ohne Umwege aus der Ferne zu steuern – egal ob du im Unterricht sitzt, lernst oder in der Entwicklungsphase bist.[7][1][4][3]

[1](https://www.heise.de/tipps-tricks/Raspberry-Pi-SSH-einrichten-so-geht-s-4190645.html)
[2](https://kofler.info/tag/ssh/)
[3](https://trekstor-onlineshop.de/raspberry-pi-fernzugriff/)
[4](https://blog.berrybase.de/mit-remote-access-einem-raspberry-pi-steuern/)
[5](https://www.ionos.de/digitalguide/server/konfiguration/raspberry-pi-ssh-server-starten-so-funktionierts/)
[6](https://www.elektronik-kompendium.de/sites/raspberry-pi/2206121.htm)
[7](https://www.raspberrypi.com/documentation/remote-access/)
[8](https://www.onlogic.com/de/blog/how-to-ueber-ssh-auf-den-raspberry-pi-zugreifen/)
[9](https://www.elektronik-kompendium.de/sites/raspberry-pi/2006101.htm)
[10](https://jankarres.de/2014/02/raspberry-pi-ssh-verbindung-aufbauen-und-ssh-verwenden/)
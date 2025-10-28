# USB-C PD

USB-C PD/USV bei der Stromversorgung des Raspberry Pi bedeutet, dass man den Raspberry Pi über einen USB-C Anschluss mit Power Delivery (PD) versorgen kann und hierbei auch eine unterbrechungsfreie Stromversorgung (USV) nutzen kann, um den Betrieb bei Stromausfällen sicherzustellen. 

Wichtig ist, dass für den Raspberry Pi 4 und 5 ein USB-C Netzteil verwendet wird, das mindestens 12,5 bis 15 Watt Leistung bringt (also z.B. 5 V bei 3 A bis 5 A). Das offizielle Raspberry Pi USB-C PD-Netzteil kann sogar bis zu 45 W Leistung bringen, mit variabler Ausgangsspannung zwischen 5 V und 20 V, was eine stabile und flexible Versorgung ermöglicht. USB-C PD heißt, dass das Netzteil und der Raspberry Pi sich abstimmen, welche Spannung und Stromstärke optimal sind.

Zur USV: Für sicherheitskritische Anwendungen oder wenn Stromausfälle vermieden werden sollen, eignet sich eine unterbrechungsfreie Stromversorgung (USV), die den Raspberry Pi bei Stromausfall automatisch auf eine Batterie umschaltet. Es gibt spezielle USV-Module für den Raspberry Pi, die intelligent erkennen, wenn der Strom ausfällt, und so einen sauberen Shutdown ermöglichen.

Wichtig für Nutzer von DOITPi (Bildung, Entwickler:innen, Lernende) ist:

- Ein USB-C PD-Netzteil sorgt für stabilen, variablen Strom, ideal für Raspberry Pi 4 und 5 und Zubehör.
- Die USV sorgt für unterbrechungsfreien Betrieb und schützt vor Datenverlust.
- Kabel und Netzteil müssen kompatibel sein, manche "intelligente" USB-C-Kabel können Probleme machen (Raspberry Pi 4 hatte eine Platinenrevision für USB-C-Konnektivität).
- Offizielle Raspberry Pi USB-C PD-Netzteile sind zu empfehlen.
- Wer mobil oder netzunabhängig arbeiten will, kann auch auf Powerbanks mit USB-C PD zurückgreifen.
- Wer USV-Funktionalität will, sollte auf spezialisierte USV-Module oder Ergänzungslösungen achten, die in Raspberry Pi Projekte integriert werden können.

Für den schnellen und zuverlässigen Start mit DOITPi ist also ein gutes USB-C PD-Netzteil plus bei Bedarf eine USV das ideale Setup, um sicher vor Stromunterbrechungen und Leistungsproblemen zu bleiben.

Diese Infos helfen, praxisnah und sicher Projekte mit Raspberry Pi und DOITPi zu realisieren, auch in Bildungseinrichtungen, Makerspaces oder bei DevOps/IoT-Projekten.[1][2][3][6]

[1](https://www.smarthome-tricks.de/raspberry-pi/stromversorgung-fuer-den-raspberry-pi-verschiedene-moeglichkeiten-und-unterbrechungsfreie-stromversorgung-usv/)
[2](https://kofler.info/usb-c-aerger-mit-dem-raspberry-pi-4/)
[3](https://botland.de/raspberry-pi-stromversorgung/26287-raspberry-pi-45w-usb-c-netzteil-offizielles-usb-c-netzteil-51v-5a-fur-raspberry-pi-5-weiss-5056561805146.html)
[4](https://kofler.info/category/raspberry-pi/page/3/)
[5](https://www.rasppishop.de/Raspberry-Pi-27W-USB-C-Netzteil-schwarz-EU)
[6](https://www.youtube.com/watch?v=K0ruWrXuu-c)
[7](https://www.berrybase.de/raspberry-pi/raspberry-pi-computer/stromversorgung/)
[8](https://de.aliexpress.com/item/1005008126330111.html)
[9](https://www.reddit.com/r/UsbCHardware/comments/ojzz7n/the_usbc_ups_the_world_needs/)
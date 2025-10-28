### Testinfra – Infrastruktur testen wie Software

Testinfra ist ein Werkzeug, mit dem du deine Serverumgebung **automatisiert testen** kannst – ähnlich wie du mit `pytest` deinen Programmcode testest. Stell dir vor: Du hast mit Ansible, Terraform oder DOITPi ein System automatisch eingerichtet. Jetzt willst du **sicher sein**, dass alles so läuft, wie du es wolltest. Genau da kommt Testinfra ins Spiel.

Testinfra ist **Python-basiert** und baut direkt auf `pytest` auf. Jede Testdefinition ist ein normales Python-Skript – das macht es sehr flexibel. Es verbindet sich zu deinem Zielsystem per SSH oder Docker und prüft dort Dinge wie:

- Ist ein bestimmtes Paket installiert?  
- Läuft der gewünschte Dienst (z. B. nginx, sshd)?  
- Ist eine Datei mit bestimmten Berechtigungen vorhanden?  
- Lauscht ein Port auf der richtigen Adresse?

Ein einfacher Test sieht etwa so aus:

```python
def test_nginx_is_running_and_enabled(host):
    nginx = host.service("nginx")
    assert nginx.is_running
    assert nginx.is_enabled
```

Das liest sich fast wie menschliche Sprache – und genau das macht Testinfra so angenehm zu nutzen.

### Warum ist das für DOITPi spannend?

DOITPi verfolgt das Ziel, **automatisierte DevOps- und IoT-Setups auf dem Raspberry Pi** bereitzustellen. Wenn du ein solches Setup wiederholt auf vielen Pis ausrollst (etwa in einem Kurs oder Labor), willst du sicherstellen, dass:

- alle nötigen Pakete installiert sind,  
- die Dienste auch wirklich laufen,  
- die Netzwerkeinstellungen korrekt gesetzt sind,  
- und die IoT-Geräte richtig verbunden sind.

Testinfra übernimmt diese **Überprüfungsschicht** – automatisch, reproduzierbar, und ohne sich auf „ich glaube, das passt schon“ zu verlassen. So können Lernende, Entwickler:innen und Lehrkräfte sofort sehen, ob ihr Setup **wirklich** funktioniert.

Kurz: Testinfra ist das Bindeglied zwischen **automatisierter Konfiguration** (z. B. mit Ansible) und **qualitätsgesichertem Deployment**.  

```markdown

\# Supervision DHCP avec Stork



\## Objectif



Surveiller l’infrastructure DHCP Kea via Stork.



---



\## Architecture



| Composant | Rôle |

|----------|------|

| Stork Server | Interface Web |

| Stork Agent | Collecte |

| Kea | DHCP |



---



\## Installation PostgreSQL



```bash

sudo apt install -y postgresql

sudo -u postgres psql

CREATE USER stork WITH PASSWORD 'password';

CREATE DATABASE stork OWNER stork;

\\q

Installation Stork

sudo apt install -y isc-stork-server isc-stork-agent

Configuration

sudo cp configs/stork/stork.env.example /etc/default/stork-server

sudo nano /etc/default/stork-server

Démarrage

sudo systemctl enable --now stork-server

sudo systemctl enable --now stork-agent

Accès Web

Navigateur :



http://192.168.56.10:8080

Connexion à Kea

Vérifier Control Agent :



curl http://127.0.0.1:8000

Vérifications

systemctl status stork-server

systemctl status stork-agent

Sécurité

Interface accessible LAN uniquement



Accès DB protégé



API non exposée WAN


\# Déploiement DHCP avec Kea — Debian 12



\## Objectif



Mettre en place un serveur DHCP moderne basé sur Kea,

intégrable avec la supervision Stork.



---



\## Prérequis



\- Debian 12 minimal

\- Interface LAN : enp0s8

\- IP serveur : 192.168.56.10

\- Pare-feu configuré



---



\## Installation



```bash

sudo apt update

sudo apt install -y kea-dhcp4-server kea-ctrl-agent



Déploiement des configurations

sudo cp configs/kea/kea-dhcp4.conf /etc/kea/

sudo cp configs/kea/kea-ctrl-agent.conf /etc/kea/



Préparation des logs

sudo mkdir -p /var/log/kea /var/lib/kea

sudo chown -R kea:kea /var/log/kea /var/lib/kea



Validation

sudo kea-dhcp4 -t /etc/kea/kea-dhcp4.conf

sudo kea-ctrl-agent -t /etc/kea/kea-ctrl-agent.conf



Démarrage

sudo systemctl enable --now kea-dhcp4-server

sudo systemctl enable --now kea-ctrl-agent



Vérification

sudo ss -ulnp | grep :67

sudo tail -f /var/log/kea/kea-dhcp4.log


1) Installation et déploiement KEA (Debian 12)
A) Installer Kea
sudo apt update
sudo apt install -y kea-dhcp4-server kea-ctrl-agent

B) Créer dossiers logs + leases
sudo mkdir -p /var/log/kea /var/lib/kea
sudo touch /var/log/kea/kea-dhcp4.log /var/log/kea/kea-ctrl-agent.log
sudo chown -R kea:kea /var/log/kea /var/lib/kea
sudo chmod 750 /var/log/kea /var/lib/kea

C) Copier tes configs depuis GitHub
sudo cp configs/kea/kea-dhcp4.conf /etc/kea/kea-dhcp4.conf
sudo cp configs/kea/kea-ctrl-agent.conf /etc/kea/kea-ctrl-agent.conf

D) IMPORTANT : activer le control-socket dans le service DHCP4

Dans /etc/kea/kea-dhcp4.conf, ajoute cette section (si tu veux être strict) :

Elle est implicite côté agent, mais on la définit explicitement :

Ajoute dans Dhcp4 :

"control-socket": {
  "socket-type": "unix",
  "socket-name": "/run/kea/kea4-ctrl-socket"
},

E) Tester la config
sudo kea-dhcp4 -t /etc/kea/kea-dhcp4.conf
sudo kea-ctrl-agent -t /etc/kea/kea-ctrl-agent.conf

F) Démarrer services
sudo systemctl enable --now kea-dhcp4-server
sudo systemctl enable --now kea-ctrl-agent

sudo systemctl status kea-dhcp4-server --no-pager
sudo systemctl status kea-ctrl-agent --no-pager

G) Vérifier écoute + logs
sudo ss -ulnp | grep ":67"        # DHCP
sudo ss -tulpn | grep ":8000"     # Control Agent
sudo tail -n 50 /var/log/kea/kea-dhcp4.log

Pare-feu (nftables)

Ajoute/assure :

UDP 67/68 (DHCP)
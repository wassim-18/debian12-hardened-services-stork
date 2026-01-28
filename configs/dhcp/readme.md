✅ Déploiement sur Debian (copier/coller)

Depuis la racine de ton projet :

# 1) Copier configs
sudo cp configs/dhcp/isc-dhcp-server.default /etc/default/isc-dhcp-server
sudo cp configs/dhcp/dhcpd.conf /etc/dhcp/dhcpd.conf
sudo cp configs/dhcp/rsyslog-dhcpd.conf /etc/rsyslog.d/30-dhcpd.conf

# 2) Créer le fichier log (et droits)
sudo touch /var/log/dhcpd.log
sudo chown syslog:adm /var/log/dhcpd.log
sudo chmod 640 /var/log/dhcpd.log

# 3) Redémarrer rsyslog + DHCP
sudo systemctl restart rsyslog
sudo systemctl restart isc-dhcp-server

# 4) Vérifier
sudo systemctl status isc-dhcp-server --no-pager

✅ Vérifications 
Vérifier que DHCP écoute sur le port 67
sudo ss -ulnp | grep ":67"

Voir les leases
sudo cat /var/lib/dhcp/dhcpd.leases | tail -n 50

Suivre les logs dédiés
sudo tail -f /var/log/dhcpd.log

⚠️ Rappel nftables (sinon DHCP ne marche pas)

Sur ton serveur firewall/DHCP, il faut autoriser :

UDP 67 (serveur)

UDP 68 (client)

Dans ton nftables.conf, c’est déjà prévu ✅
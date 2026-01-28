✅ 1 Déploiement sur Debian

Depuis la racine du projet :

sudo cp configs/bind9/named.conf.local /etc/bind/
sudo cp configs/bind9/db.exemple.local /etc/bind/
sudo cp configs/bind9/db.192 /etc/bind/

✅ 2 Vérifier avant redémarrage (OBLIGATOIRE)
sudo named-checkconf
sudo named-checkzone exemple.local /etc/bind/db.exemple.local
sudo named-checkzone 56.168.192.in-addr.arpa /etc/bind/db.192


➡️ Tout doit afficher : OK

✅ 3 Redémarrer BIND9
sudo systemctl restart bind9
sudo systemctl status bind9 --no-pager

✅ 4 Tests (preuves portfolio)
dig @127.0.0.1 server.exemple.local
dig @127.0.0.1 -x 192.168.56.10
nslookup www.exemple.local 127.0.0.1
🛠️ Installation & Déploiement sur Debian
1️⃣ Installer ProFTPd
sudo apt update
sudo apt install -y proftpd-basic

2️⃣ Créer certificats TLS
sudo openssl req -new -x509 -days 365 -nodes \
 -out /etc/ssl/certs/proftpd.pem \
 -keyout /etc/ssl/private/proftpd.key

sudo chmod 600 /etc/ssl/private/proftpd.key

3️⃣ Créer dossiers logs
sudo mkdir -p /var/log/proftpd
sudo touch /var/log/proftpd/proftpd.log /var/log/proftpd/xferlog /var/log/proftpd/access.log /var/log/proftpd/tls.log
sudo chown -R proftpd:adm /var/log/proftpd
sudo chmod 750 /var/log/proftpd

4️⃣ Copier tes configs depuis GitHub
sudo cp configs/ftp/proftpd.conf /etc/proftpd/proftpd.conf
sudo cp configs/ftp/tls.conf /etc/proftpd/tls.conf
sudo cp configs/ftp/passive.conf /etc/proftpd/conf.d/passive.conf

5️⃣ Activer TLS dans ProFTPd

Édite /etc/proftpd/modules.conf et vérifie que TLS est chargé :

sudo nano /etc/proftpd/modules.conf


Assure-toi que cette ligne n’est pas commentée :

LoadModule mod_tls.c

6️⃣ Tester et redémarrer
sudo proftpd -t
sudo systemctl restart proftpd
sudo systemctl status proftpd --no-pager

🔐 Pare-feu nftables (ports FTP)

Tu dois autoriser :

TCP 21 (ou 2100 si tu changes)

TCP 30000-30100 (passif)

(optionnel) TCP 990 si FTPS implicite (pas nécessaire ici)

➡️ Ajoute dans nftables.conf (input) :

tcp dport 21 accept
tcp dport 30000-30100 accept

✅ Tests (preuves GitHub)
1) Vérifier écoute
sudo ss -tulpn | egrep ":21|30000"

2) Test FTPS (avec openssl)
openssl s_client -connect 127.0.0.1:21 -starttls ftp

3) Logs
sudo tail -f /var/log/proftpd/proftpd.log
sudo tail -f /var/log/proftpd/tls.log
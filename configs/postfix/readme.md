🛠️ Installation sur Debian
1️⃣ Installer paquets
sudo apt install -y postfix dovecot-imapd dovecot-pop3d dovecot-lmtpd


Choisir : Internet Site

2️⃣ Certificat TLS (auto-signé lab)
sudo openssl req -new -x509 -days 365 -nodes \
 -out /etc/ssl/certs/mail.pem \
 -keyout /etc/ssl/private/mail.key

sudo chmod 600 /etc/ssl/private/mail.key

3️⃣ Copier configs depuis GitHub
sudo cp configs/mail/postfix-main.cf /etc/postfix/main.cf

sudo cp configs/mail/dovecot.conf /etc/dovecot/
sudo cp configs/mail/10-auth.conf /etc/dovecot/conf.d/
sudo cp configs/mail/10-master.conf /etc/dovecot/conf.d/
sudo cp configs/mail/10-ssl.conf /etc/dovecot/conf.d/

4️⃣ Redémarrer services
sudo systemctl restart postfix
sudo systemctl restart dovecot

sudo systemctl status postfix --no-pager
sudo systemctl status dovecot --no-pager

✅ Tests (preuves GitHub)
SMTP + TLS
openssl s_client -connect localhost:587 -starttls smtp

IMAP
openssl s_client -connect localhost:993

Logs
sudo tail -f /var/log/mail.log

🔐 Ports à ouvrir (nftables)
Service	Port
SMTP	25
Submission	587
SMTPS	465
IMAPS	993
POP3S	995
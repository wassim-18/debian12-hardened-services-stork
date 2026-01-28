🛠️ Installation \& Déploiement

1️⃣ Installer Fail2Ban

sudo apt update

sudo apt install -y fail2ban



2️⃣ Copier config depuis GitHub

sudo cp configs/fail2ban/jail.local /etc/fail2ban/jail.local



3️⃣ Vérifier filtres disponibles

ls /etc/fail2ban/filter.d/





Tu dois voir :



sshd.conf

nginx-http-auth.conf

postfix.conf

dovecot.conf

proftpd.conf





(Sinon → on les ajoute.)



4️⃣ Redémarrer

sudo systemctl enable --now fail2ban

sudo systemctl restart fail2ban

sudo systemctl status fail2ban --no-pager



✅ Vérifications (preuves GitHub)

Jails actifs

sudo fail2ban-client status



Jail spécifique

sudo fail2ban-client status sshd

sudo fail2ban-client status postfix

sudo fail2ban-client status proftpd



🔥 Simulation d’attaque (pour portfolio)

SSH brute force



Depuis Kali/autre PC :



hydra -l test -P rockyou.txt ssh://192.168.56.10



FTP brute

hydra -l test -P rockyou.txt ftp://192.168.56.10



Mail

hydra -l test -P rockyou.txt smtp://192.168.56.10:587



Vérifier bannissement

sudo nft list ruleset | grep fail2ban





ou



sudo fail2ban-client banned


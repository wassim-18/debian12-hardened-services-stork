🛠️ Installation + Déploiement
1️⃣ Installer NGINX + Certbot (optionnel)
sudo apt install -y nginx openssl

2️⃣ Certificat (lab auto-signé)
sudo openssl req -new -x509 -days 365 -nodes \
 -out /etc/ssl/certs/nginx.pem \
 -keyout /etc/ssl/private/nginx.key

sudo chmod 600 /etc/ssl/private/nginx.key

3️⃣ Copier configs depuis GitHub
sudo cp configs/nginx/nginx.conf /etc/nginx/
sudo cp configs/nginx/limit.conf /etc/nginx/conf.d/
sudo cp configs/nginx/default-site.conf /etc/nginx/sites-available/default

4️⃣ Tester config
sudo nginx -t


Doit afficher :

syntax is ok
test is successful

5️⃣ Redémarrer
sudo systemctl restart nginx
sudo systemctl status nginx --no-pager

✅ Tests (preuves GitHub)
HTTPS
openssl s_client -connect localhost:443

Headers
curl -I https://exemple.local -k

DoS
ab -n 2000 -c 100 https://exemple.local/

🔐 Ports firewall

Assure :

80 / TCP
443 / TCP


(ton nftables les autorise déjà 👍)
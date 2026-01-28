Installer Stork (version Debian package)

Selon ton cours, tu as déjà une procédure. Ici je te donne la version “générique Debian” :

Installer PostgreSQL (recommandé)

sudo apt install -y postgresql


Créer DB + user

sudo -u postgres psql <<'SQL'
CREATE USER stork WITH PASSWORD 'CHANGE_ME';
CREATE DATABASE stork OWNER stork;
SQL


Installer Stork (paquets)


Ensuite :

C) Configurer Stork Server (env / systemd override)

Copier le template (et modifier le mot de passe)

sudo cp configs/stork/stork.env.example /etc/default/stork-server
sudo nano /etc/default/stork-server


Démarrer

sudo systemctl enable --now stork-server
sudo systemctl status stork-server --no-pager

5) STORK AGENT — connexion à KEA

Sur la machine qui héberge Kea (souvent la même), installe l’agent Stork, puis :

Stork va détecter Kea via le Control Agent (port 8000) et le control socket.

Vérifie que :

kea-ctrl-agent tourne

http://SERVER_IP:8000/ répond (au moins accessible)

le socket /run/kea/kea4-ctrl-socket existe

Test rapide :

curl -s http://127.0.0.1:8000/ | head
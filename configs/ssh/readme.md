⚠️ À modifier absolument

Remplace AllowUsers wassim admin par tes vrais users (sinon tu risques de bloquer l’accès).

2) Appliquer sans se verrouiller (méthode safe)
A) Vérifier la config (sans redémarrer)

Sur Debian :

sudo sshd -t
echo $?


Si 0 → OK.

B) Faire une copie de sauvegarde
sudo cp /etc/ssh/sshd_config /etc/ssh/sshd_config.bak

C) Copier ton fichier du repo vers /etc/ssh

Depuis la racine du projet :

sudo cp configs/ssh/sshd_config /etc/ssh/sshd_config

D) Redémarrer SSH
sudo systemctl restart ssh
sudo systemctl status ssh --no-pager

3) Vérifications (preuve pour ton README)
sshd -T | egrep "permitrootlogin|passwordauthentication|pubkeyauthentication|maxauthtries|allowusers|loglevel"

4) Petite recommandation “pro” (bonus)
🔒 Option plus sécurisée (recommandée)

Quand tu seras prêt : désactiver le mot de passe et garder uniquement les clés SSH :

PasswordAuthentication no


Mais fais-le seulement après avoir testé une connexion par clé publique.
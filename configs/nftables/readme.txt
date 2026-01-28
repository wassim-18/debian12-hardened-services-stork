✅ Activer nftables (commandes)
1) Copier le fichier vers Debian

Depuis ta machine Debian (ou via SCP), puis :

sudo cp /chemin/vers/nftables.conf /etc/nftables.conf

2) Tester avant d’activer
sudo nft -f /etc/nftables.conf
sudo nft list ruleset

3) Activer au démarrage
sudo systemctl enable --now nftables
sudo systemctl status nftables --no-pager

✅ Vérifications “preuve GitHub”
sudo nft list ruleset
sudo ss -tulpn | egrep ":22|:53|:67|:80|:443|:25|:465|:587"

⚠️ IMPORTANT (ne pas te bloquer)

Si tu administres le serveur depuis un autre PC, garde ta session SSH ouverte, et ouvre une 2e session pour tester.

En cas de blocage :

sudo nft flush ruleset
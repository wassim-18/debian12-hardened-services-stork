#!/bin/bash

echo "[+] Déploiement configurations"

cp configs/ssh/sshd_config /etc/ssh/
cp configs/nftables/nftables.conf /etc/
cp configs/bind9/* /etc/bind/
cp configs/dhcp/* /etc/dhcp/
cp configs/nginx/* /etc/nginx/
cp configs/postfix/main.cf /etc/postfix/
cp configs/fail2ban/jail.local /etc/fail2ban/

systemctl restart ssh nftables bind9 isc-dhcp-server nginx postfix fail2ban

echo "[OK] Configurations appliquées"

#!/bin/bash

echo "[+] Installation services"

apt install -y \
  openssh-server \
  nftables \
  bind9 \
  isc-dhcp-server \
  nginx \
  postfix \
  proftpd-basic \
  fail2ban \
  mariadb-server

echo "[OK] Services installés"

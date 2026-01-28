#!/bin/bash

echo "[+] Mise à jour système"

apt update && apt upgrade -y

apt install -y sudo curl wget git net-tools vim ufw

echo "[OK] Base système prête"

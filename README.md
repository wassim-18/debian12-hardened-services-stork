\# Debian 12 Durci — Services \& Sécurité + Supervision Stork



\## 📌 Description



Ce projet présente la mise en place complète d’un serveur Debian 12 minimal,

durci et sécurisé, intégrant plusieurs services réseau critiques et une

supervision centralisée via Stork.



L’objectif est de fournir un guide reproductible de déploiement orienté

environnement entreprise.



---



\## 🎯 Objectifs



\- Installer Debian 12 minimal

\- Sécuriser SSH et les accès

\- Configurer nftables (pare-feu restrictif)

\- Déployer DNS (BIND9) et DHCP (ISC/Kea)

\- Mettre en place Stork

\- Sécuriser FTP, Web et Mail

\- Activer Fail2Ban

\- Valider via tests d’attaque



---



\## 🏗️ Architecture cible



| Élément | Valeur Exemple |

|---------|---------------|

| OS | Debian 12 |

| IP Serveur | 192.168.56.10 |

| Domaine | exemple.local |

| LAN | 192.168.56.0/24 |

| WAN | NAT |

| Interface LAN | enp0s8 |

| Interface WAN | enp0s3 |



---



\## 📂 Structure du dépôt



debian12-hardened-services-stork/

├── configs/

├── docs/

├── scripts/

└── README.md





---



\## 🛠️ Services déployés



| Service | Usage | Sécurité |

|---------|-------|----------|

| SSH | Administration | Hardening |

| nftables | Firewall | Policy DROP |

| BIND9 | DNS | ACL + zones |

| DHCP | Attribution IP | Logs |

| Stork | Supervision | Dashboard |

| ProFTPd | FTP | Chroot |

| NGINX | Web | HTTPS |

| Postfix | Mail | TLS/SASL |

| Fail2Ban | IDS léger | Ban IP |



---



\## 🚀 Déploiement rapide



```bash

git clone https://github.com/wassim-18/debian12-hardened-services-stork

cd debian12-hardened-services-stork

sudo ./scripts/00-bootstrap.sh

sudo ./scripts/01-install-packages.sh

sudo ./scripts/02-apply-configs.sh

sudo ./scripts/03-verify.sh

🔍 Tests de sécurité

Voir : docs/11-Tests-Attaque-Validation.md



⚠️ Avertissement

Projet destiné à un usage pédagogique en environnement contrôlé.



👨‍💻 Auteur

Wassim Ben Younes

Étudiant — Infrastructure \& Cybersécurité

GitHub : https://github.com/wassim-18


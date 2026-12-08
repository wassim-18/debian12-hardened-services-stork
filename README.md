# Debian 12 : connecter les postes et superviser les baux

**BIND9 · Kea DHCP · Stork · nftables**

Un poste peut avoir une adresse IP et pourtant ne pas réussir à résoudre le nom d’un serveur. Ce laboratoire sépare ces deux fonctions pour apprendre à diagnostiquer le bon service, puis ajoute une vue de supervision pour suivre Kea depuis Stork.

## Architecture du labo

```mermaid
flowchart LR
    Client["Poste du réseau de test"] -->|"Bail DHCP"| Kea["Kea DHCPv4"]
    Client -->|"Résolution de noms"| DNS["BIND9"]
    Stork["Tableau Stork"] -->|"Via un agent Stork"| API["Interface de contrôle Kea"]
    API --> Kea
```

*Schéma d’architecture, pas une capture de déploiement. Les exemples utilisent un segment privé et isolé.*

## Ce que contient le dépôt

| Fonction | Ressource | À observer |
|---|---|---|
| Résolution DNS | [Fichiers de zone BIND9](configs/bind9/) | Un nom de laboratoire résout vers l’adresse prévue. |
| Adressage automatique | [Guide Kea](docs/05-DHCP-Kea.md) · [exemples de configuration](configs/kea/) | Un poste reçoit un bail et les options réseau attendues. |
| Supervision DHCP | [Guide Stork](docs/06-Stork-Supervision.md) · [paramètres d’exemple](configs/stork/) | L’agent est visible et remonte l’état de Kea. |
| Durcissement du serveur | [Pare-feu](configs/nftables/) · [SSH](configs/ssh/) · [Fail2Ban](configs/fail2ban/) | Les accès d’administration et les services sont autorisés seulement là où ils sont nécessaires. |

Le dépôt contient aussi des exemples distincts pour [NGINX](configs/nginx/), [Postfix/Dovecot](configs/postfix/) et [ProFTPD](configs/ftp/). L’ancienne configuration [ISC DHCP](configs/dhcp/) est conservée comme référence : ne pas la faire répondre en même temps que Kea sur le même segment.

## Monter le labo, service par service

1. Préparer un serveur Debian 12 et un client sur un réseau privé avec une console de VM accessible. Adapter l’interface, l’adressage et les noms de zone des exemples.
2. Mettre en place BIND9 et vérifier la syntaxe avant activation. Depuis le client, interroger le serveur sur un nom de la zone du labo.
3. Configurer Kea en suivant le [guide DHCP](docs/05-DHCP-Kea.md). Après renouvellement du bail sur le client, comparer adresse, masque et DNS reçus avec la configuration prévue.
4. Installer Stork et configurer la relation serveur/agent d’après le [guide de supervision](docs/06-Stork-Supervision.md). Restreindre l’interface de contrôle Kea à la boucle locale si seule une connexion locale est nécessaire; sinon, limiter l’accès au réseau d’administration autorisé.
5. Vérifier le bail côté client, puis sa visibilité côté supervision. Appliquer le pare-feu après avoir testé les règles et conservé un accès console.

## Tests à montrer en entretien

- **DNS** : interroger la zone locale avec `dig @ADRESSE_DNS NOM_DU_LABO` en remplaçant les deux valeurs.
- **DHCP** : vérifier que le poste obtient un bail dans la plage configurée, avec le bon serveur DNS.
- **Stork** : vérifier l’état de l’agent et rapprocher le bail observé sur le client d’une entrée de supervision.

> **Périmètre.** Configurations et guides pédagogiques, sans capture de validation publiée dans ce dépôt. Le [script historique d’application](scripts/02-apply-configs.sh) référence des chemins qui ne correspondent pas tous aux fichiers versionnés; le script de vérification est vide. Ce n’est donc pas une installation en une commande.

**Wassim Ben Younes** · [Portfolio technique](https://wassim-18.github.io/Portfolio/#projets)

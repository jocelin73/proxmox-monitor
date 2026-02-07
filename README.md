# Proxmox Mini Monitor

Un script Bash léger pour monitorer ton cluster Proxmox et tes LXC via l'API REST.  
Simple, rapide, et sécurisé avec un token API read-only.

---

## Prérequis

- Un compte utilisateur Proxmox avec **droits lecture seule**.
- Un **API Token** généré pour ce compte.
- Une machine Linux (ou LXC) pour exécuter le script.

---

## Installation et utilisation

1. **Cloner le repo :**

git clone git@github.com:jocelin73/proxmox-mini-monitor.git
cd proxmox-mini-monitor

## Configurer le fichier .env :

cp .env.example .env
nano .env

## Remplir les variables avec tes informations Proxmox :

HOST="https://IP_PROXMOX:8006"
NODE="pve"
TOKEN_ID="monitor@pve!token"
TOKEN_SECRET="TON_SECRET"

## Rendre le script exécutable :

chmod +x run.sh

## Lancer le script :

./run.sh

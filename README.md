# Projet Cloud : Migration d'une application web multi-tiers vers AWS

- **Équipe :** Sarra Bouhlel et Youssef Ben Taleb 
- **Sujet :** Proposition 1, déploiement et migration d'une application web 2-tiers (VM locale Vagrant/VirtualBox vers AWS Academy)
- **Encadrante :** Imen Nasr

## Architecture
- **Local :** VM Vagrant/VirtualBox
- **AWS :** 2 instances EC2 Ubuntu dans un VPC
  - `server_web1` : application Node.js/Express (port 3000), groupe de sécurité `web-sg`
  - `server_db11` : MySQL (port 3306), groupe de sécurité `db-sg`
- `db-sg` n'accepte le port 3306 que depuis `web-sg`.

## Structure du dépôt
- `app/` : code de l'application (`server.js`)
- `scripts/` : scripts de configuration et de déploiement
- `vagrant/` : environnement local (Vagrantfile)
- `docs/` : documentation

## Déploiement
1. **Local :** dans `vagrant/`, lancer `vagrant up`.
2. **AWS :** créer `server_db11` avec le script MySQL (base `appdb`, utilisateur `appuser`, table `users`), puis `server_web1` avec le script Node.js.
3. L'application lit sa configuration dans des variables d'environnement : `DB_HOST`, `DB_USER`, `DB_PASS`, `DB_NAME`. `DB_HOST` contient l'IP privée de `server_db11`.

## Test
L'IP publique de `server_web1` change à chaque redémarrage du lab AWS Academy
(IP dynamique, pas d'Elastic IP). Elle se lit dans EC2 → server_web1 → Adresse IPv4 publique.

- `http://<IP_PUBLIQUE_WEB>:3000/` affiche `App OK`
- `http://<IP_PUBLIQUE_WEB>:3000/users` renvoie les utilisateurs de la base en JSON

Seule l'IP **privée** de `server_db11` (utilisée dans `DB_HOST`) reste stable après un arrêt/démarrage.

## Démo vidéo
https://drive.google.com/file/d/1LaSk6fsbNthOtmL8x_e2udN6Tz-ckkni/view?usp=sharing
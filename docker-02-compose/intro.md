# Docker Compose — Gère plusieurs services 🐙

## Pourquoi Compose ?

Jusqu'ici, tu lances tes containers un par un avec `docker run`. Ça marche pour un seul container, mais en vrai, une app c'est souvent :
- Un **backend** (API, web server)
- Une **base de données** (PostgreSQL, MySQL)
- Un **cache** (Redis)
- Peut-être un **reverse proxy** (Nginx)

Lancer et connecter tout ça à la main ? Non merci. 🙅

**Docker Compose** te permet de définir tous tes services dans un seul fichier YAML et de tout lancer d'une commande.

## Ce que tu vas faire

1. Écrire ton premier `docker-compose.yml` (web + Redis)
2. Lancer et gérer tes services
3. Ajouter PostgreSQL à ton stack
4. Configurer des volumes pour la persistance

## Prérequis

Docker et Docker Compose sont déjà installés. C'est parti !

⏱️ ~25 minutes

# Explore les images et containers 🔍

## Les images téléchargées

Regarde quelles images Docker a téléchargées sur ta machine :

```bash
docker images
```

Tu devrais voir au moins `hello-world` et `ubuntu`. Une image, c'est un **template** en lecture seule. Un container, c'est une **instance** qui tourne (ou qui a tourné) à partir d'une image.

## Les containers actifs

Affiche les containers en cours d'exécution :

```bash
docker ps
```

Probablement vide — tes containers précédents ont fini leur job et se sont arrêtés.

## Tous les containers (même arrêtés)

```bash
docker ps -a
```

Là tu vois tout : les containers `hello-world` et `ubuntu` que tu as lancés. Note le **STATUS** — `Exited`.

## Un peu de ménage

Les containers arrêtés prennent de la place. Supprime-les :

```bash
docker container prune -f
```

Vérifie :

```bash
docker ps -a
```

Propre ! 🧹

## Ce qu'il faut retenir

- `docker images` → liste les images locales
- `docker ps` → containers en cours d'exécution
- `docker ps -a` → **tous** les containers (y compris arrêtés)
- `docker container prune` → supprime les containers arrêtés

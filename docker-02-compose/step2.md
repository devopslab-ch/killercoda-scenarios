# Lance et gère tes services 🚀

## Démarre le stack

```bash
cd ~/compose-lab
docker compose up -d --build
```

- `up` : crée et démarre les containers
- `-d` : mode détaché (arrière-plan)
- `--build` : force le build de l'image

## Vérifie que tout tourne

```bash
docker compose ps
```

Tu devrais voir tes deux services `web` et `redis` avec le statut `Up`.

## Teste l'app

```bash
curl http://localhost:5000
```

Relance plusieurs fois :

```bash
curl http://localhost:5000
curl http://localhost:5000
curl http://localhost:5000
```

Le compteur de visites s'incrémente à chaque appel ! Redis stocke la valeur et persiste entre les requêtes.

## Consulte les logs

```bash
docker compose logs
```

Pour suivre les logs en temps réel (Ctrl+C pour quitter) :

```bash
docker compose logs -f web
```

## Commandes utiles

| Commande | Rôle |
|----------|------|
| `docker compose ps` | État des services |
| `docker compose logs` | Tous les logs |
| `docker compose logs -f web` | Logs d'un service en live |
| `docker compose stop` | Arrête les containers (sans supprimer) |
| `docker compose down` | Arrête et supprime containers + réseau |
| `docker compose restart` | Redémarre les services |

## Arrête et redémarre

```bash
docker compose down
docker compose up -d
```

Remarque : après `down` + `up`, le compteur repart à zéro. Pourquoi ? Parce que Redis stocke ses données **en mémoire dans le container**. Quand le container est supprimé, les données disparaissent. On va régler ça avec les volumes ! 💾

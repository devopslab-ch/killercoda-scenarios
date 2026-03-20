# Ajoute une base de données PostgreSQL 🐘

## Enrichis ton stack

On va ajouter PostgreSQL à notre `docker-compose.yml`. Édite le fichier :

```bash
cd ~/compose-lab
cat > docker-compose.yml << 'EOF'
services:
  web:
    build: .
    ports:
      - "5000:5000"
    depends_on:
      - redis
      - db
    environment:
      - DB_HOST=db
      - DB_USER=devops
      - DB_PASSWORD=devops123
      - DB_NAME=myapp

  redis:
    image: redis:7-alpine

  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_USER: devops
      POSTGRES_PASSWORD: devops123
      POSTGRES_DB: myapp
    ports:
      - "5432:5432"
EOF
```

## Ce qu'on a ajouté

- Un service **`db`** basé sur l'image officielle PostgreSQL
- Des **variables d'environnement** pour configurer la BDD (user, password, nom)
- Le service `web` a maintenant `db` dans ses `depends_on`
- Les mêmes credentials sont passés à `web` via `environment`

## Relance le stack

```bash
docker compose up -d --build
```

Vérifie que les 3 services tournent :

```bash
docker compose ps
```

## Teste la connexion à PostgreSQL

Connecte-toi directement à la BDD depuis le container :

```bash
docker compose exec db psql -U devops -d myapp -c "SELECT version();"
```

Tu peux aussi créer une table pour tester :

```bash
docker compose exec db psql -U devops -d myapp -c "
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    created_at TIMESTAMP DEFAULT NOW()
);
INSERT INTO users (name) VALUES ('Premier utilisateur');
SELECT * FROM users;
"
```

🎉 Tu as un stack complet : **Web + Redis + PostgreSQL** !

## Ce qu'il faut retenir

- `environment` passe des variables d'env au container
- `docker compose exec` exécute une commande dans un container en cours
- Les services communiquent par leur **nom de service** (DNS interne)

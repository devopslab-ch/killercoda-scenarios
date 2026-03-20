# Volumes et persistance 💾

## Le problème

Fais le test :

```bash
cd ~/compose-lab
docker compose down
docker compose up -d
```

Vérifie si ta table existe encore :

```bash
docker compose exec db psql -U devops -d myapp -c "SELECT * FROM users;" 2>/dev/null || echo "Table disparue !"
```

💥 Les données ont disparu ! Quand `docker compose down` supprime le container, tout ce qui était dedans part avec.

## La solution : les volumes

Les **volumes** stockent les données en dehors du container. Même si le container est détruit, les données restent.

Mets à jour `docker-compose.yml` :

```bash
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
    volumes:
      - redis-data:/data

  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_USER: devops
      POSTGRES_PASSWORD: devops123
      POSTGRES_DB: myapp
    ports:
      - "5432:5432"
    volumes:
      - pg-data:/var/lib/postgresql/data

volumes:
  pg-data:
  redis-data:
EOF
```

## Ce qui a changé

- Chaque service a un **volume nommé** (`pg-data`, `redis-data`)
- La section `volumes:` en bas **déclare** les volumes
- PostgreSQL stocke ses données dans `/var/lib/postgresql/data` → on monte un volume là
- Redis stocke dans `/data` → idem

## Teste la persistance

Relance et insère des données :

```bash
docker compose up -d --build
sleep 3
docker compose exec db psql -U devops -d myapp -c "
CREATE TABLE IF NOT EXISTS users (id SERIAL PRIMARY KEY, name VARCHAR(100));
INSERT INTO users (name) VALUES ('Données persistantes !');
SELECT * FROM users;
"
```

Maintenant, détruis et recrée :

```bash
docker compose down
docker compose up -d
sleep 3
docker compose exec db psql -U devops -d myapp -c "SELECT * FROM users;"
```

🎉 **Les données sont toujours là !** Le volume survit au cycle down/up.

## Gestion des volumes

```bash
# Liste les volumes
docker volume ls

# Inspecte un volume
docker volume inspect compose-lab_pg-data

# Pour VRAIMENT tout supprimer (y compris les volumes) :
# docker compose down -v
```

⚠️ `docker compose down -v` supprime les volumes. À utiliser avec précaution en prod !

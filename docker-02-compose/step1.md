# Écris ton premier docker-compose.yml 📝

## Crée le projet

```bash
mkdir -p ~/compose-lab && cd ~/compose-lab
```

## L'app web

Crée un petit serveur Python qui utilise Redis comme compteur de visites :

```bash
cat > app.py << 'EOF'
from http.server import HTTPServer, BaseHTTPRequestHandler
import redis
import json

r = redis.Redis(host='redis', port=6379)

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        count = r.incr('visits')
        self.send_response(200)
        self.send_header('Content-Type', 'application/json')
        self.end_headers()
        response = {"message": "Hello Compose!", "visits": int(count)}
        self.wfile.write(json.dumps(response).encode())

HTTPServer(("0.0.0.0", 5000), Handler).serve_forever()
EOF
```

Et le Dockerfile pour l'app :

```bash
cat > Dockerfile << 'EOF'
FROM python:3.11-slim
RUN pip install redis
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
EOF
```

## Le fichier Compose

Maintenant, le cœur du sujet — `docker-compose.yml` :

```bash
cat > docker-compose.yml << 'EOF'
services:
  web:
    build: .
    ports:
      - "5000:5000"
    depends_on:
      - redis

  redis:
    image: redis:7-alpine
EOF
```

## Ce qui se passe ici

- **`services`** : on définit deux services (`web` et `redis`)
- **`build: .`** : Compose va builder l'image depuis le Dockerfile local
- **`ports`** : mapping de ports comme `-p` dans `docker run`
- **`depends_on`** : `web` attend que `redis` soit lancé
- **`image: redis:7-alpine`** : utilise directement une image du Hub

Note que l'app se connecte à Redis via le hostname `redis` — c'est le nom du service. **Compose crée un réseau interne automatiquement** et chaque service est accessible par son nom. Magique ! ✨

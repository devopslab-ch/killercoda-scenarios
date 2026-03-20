# Crée ton premier Dockerfile 📝

## C'est quoi un Dockerfile ?

Un Dockerfile, c'est la **recette** pour construire une image Docker. Chaque ligne est une instruction.

## Crée ton app Python

D'abord, crée un dossier pour ton projet :

```bash
mkdir -p ~/mon-app && cd ~/mon-app
```

Crée un petit serveur web Python :

```bash
cat > app.py << 'EOF'
from http.server import HTTPServer, SimpleHTTPRequestHandler
import json

class Handler(SimpleHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header('Content-Type', 'application/json')
        self.end_headers()
        response = {"message": "Hello depuis mon container!", "status": "running"}
        self.wfile.write(json.dumps(response).encode())

if __name__ == "__main__":
    print("Serveur démarré sur le port 8080...")
    HTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
EOF
```

## Écris le Dockerfile

Maintenant, crée le Dockerfile :

```bash
cat > Dockerfile << 'EOF'
FROM python:3.11-slim

WORKDIR /app

COPY app.py .

EXPOSE 8080

CMD ["python", "app.py"]
EOF
```

## Décortiquons chaque instruction

| Instruction | Ce qu'elle fait |
|-------------|----------------|
| `FROM python:3.11-slim` | Image de base — Python 3.11 version légère |
| `WORKDIR /app` | Définit le répertoire de travail dans le container |
| `COPY app.py .` | Copie ton fichier dans l'image |
| `EXPOSE 8080` | Documente le port utilisé (informatif) |
| `CMD [...]` | Commande lancée au démarrage du container |

Vérifie que tes fichiers sont bien là :

```bash
ls -la ~/mon-app/
```

Tu devrais voir `app.py` et `Dockerfile`. Parfait, on build au prochain step ! 🏗️

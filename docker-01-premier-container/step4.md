# Build et lance ton image 🏗️

## Build l'image

Depuis le dossier de ton projet, lance le build :

```bash
cd ~/mon-app
docker build -t mon-app:v1 .
```

Le `-t mon-app:v1` donne un **nom** et un **tag** à ton image. Le `.` indique le contexte de build (le dossier courant).

Regarde Docker télécharger l'image de base, copier ton fichier, et créer l'image couche par couche.

## Vérifie que l'image existe

```bash
docker images | grep mon-app
```

Ton image `mon-app:v1` est prête !

## Lance ton container

```bash
docker run -d -p 8080:8080 --name mon-serveur mon-app:v1
```

Les flags :
- `-d` : mode **détaché** (en arrière-plan)
- `-p 8080:8080` : mappe le port 8080 de l'hôte vers le port 8080 du container
- `--name mon-serveur` : donne un nom au container

## Teste ton app

```bash
curl http://localhost:8080
```

Tu devrais voir :
```json
{"message": "Hello depuis mon container!", "status": "running"}
```

🎉 **Ton app tourne dans un container que tu as construit toi-même !**

## Vérifie que tout roule

```bash
docker ps
docker logs mon-serveur
```

## Ce qu'il faut retenir

- `docker build -t nom:tag .` → construit une image depuis un Dockerfile
- `docker run -d -p host:container` → lance en arrière-plan avec mapping de ports
- `docker logs` → consulte les logs d'un container
- `--name` → donne un nom lisible au container

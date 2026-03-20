# Lance ton premier container 🚀

## Hello World

La tradition, c'est de commencer par `hello-world`. Lance cette commande :

```bash
docker run hello-world
```

Tu devrais voir un message de bienvenue de Docker. Ce qui vient de se passer :
1. Docker a cherché l'image `hello-world` en local → pas trouvée
2. Il l'a téléchargée depuis Docker Hub
3. Il a créé un container à partir de cette image
4. Le container a affiché son message et s'est arrêté

## Un vrai shell interactif

Maintenant, lance un container Ubuntu avec un shell interactif :

```bash
docker run -it ubuntu bash
```

Tu es maintenant **à l'intérieur** d'un container Ubuntu ! Teste quelques commandes :

```bash
cat /etc/os-release
ls /
whoami
```

Tu es `root` dans un système isolé. Classe, non ?

Pour sortir du container, tape :

```bash
exit
```

## Ce qu'il faut retenir

| Flag | Rôle |
|------|------|
| `-i` | Mode interactif (garde stdin ouvert) |
| `-t` | Alloue un pseudo-terminal (TTY) |
| `-it` | Combo des deux — indispensable pour un shell |

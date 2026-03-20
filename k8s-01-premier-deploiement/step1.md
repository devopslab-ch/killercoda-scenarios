# Crée ton premier Pod 🫛

## C'est quoi un Pod ?

Un **Pod** est la plus petite unité dans Kubernetes. C'est un ou plusieurs containers qui partagent le même réseau et le même stockage. Dans 99% des cas, un Pod = un container.

## Lance un Pod directement

```bash
kubectl run mon-nginx --image=nginx:latest
```

C'est l'équivalent Kubernetes de `docker run`. Vérifie que le Pod tourne :

```bash
kubectl get pods
```

Attends que le STATUS passe à `Running` (quelques secondes) :

```bash
kubectl get pods -w
```

(Ctrl+C pour quitter le watch)

## Inspecte ton Pod

```bash
kubectl describe pod mon-nginx
```

Tu vois plein d'infos : l'image utilisée, le nœud sur lequel il tourne, les events...

## Accède aux logs

```bash
kubectl logs mon-nginx
```

## Exécute une commande dans le Pod

Comme `docker exec`, tu peux ouvrir un shell :

```bash
kubectl exec -it mon-nginx -- bash
```

Regarde la page d'accueil Nginx :

```bash
cat /usr/share/nginx/html/index.html
exit
```

## Supprime le Pod

```bash
kubectl delete pod mon-nginx
```

Vérifie :

```bash
kubectl get pods
```

Le Pod est parti. Et c'est un problème : si un Pod meurt, personne ne le relance. C'est pour ça qu'on utilise des **Deployments** (step suivant) !

## Ce qu'il faut retenir

- `kubectl run` crée un Pod directement
- `kubectl get pods` liste les Pods
- `kubectl describe`, `kubectl logs`, `kubectl exec` pour debug
- Un Pod seul n'a **pas d'auto-healing** — il faut un Deployment

# Scale et mets à jour 📈

## Scale ton app

Tu as 2 replicas. Passe à 5 :

```bash
kubectl scale deployment mon-app --replicas=5
```

Vérifie :

```bash
kubectl get pods
```

5 Pods ! Kubernetes a créé 3 nouveaux Pods en quelques secondes. Imagine faire ça en prod pour absorber un pic de trafic.

Redescends à 3 :

```bash
kubectl scale deployment mon-app --replicas=3
```

```bash
kubectl get pods
```

2 Pods ont été supprimés proprement.

## Rolling Update

Tu veux mettre à jour l'image de ton app (par exemple, passer à Nginx 1.26) :

```bash
kubectl set image deployment/mon-app nginx=nginx:1.26
```

Observe le rolling update en direct :

```bash
kubectl rollout status deployment/mon-app
```

Kubernetes remplace les Pods **un par un** : il crée un nouveau Pod avec la nouvelle image, attend qu'il soit `Running`, puis supprime un ancien. **Zéro downtime !**

Vérifie la version :

```bash
kubectl describe deployment mon-app | grep Image
```

## Historique et Rollback

Consulte l'historique des déploiements :

```bash
kubectl rollout history deployment/mon-app
```

Si la mise à jour pose problème, reviens en arrière :

```bash
kubectl rollout undo deployment/mon-app
```

Vérifie :

```bash
kubectl describe deployment mon-app | grep Image
```

Tu es revenu à Nginx 1.25. Kubernetes garde l'historique et permet de rollback instantanément.

## Nettoyage

```bash
kubectl delete deployment mon-app
kubectl delete service mon-app
```

## Ce qu'il faut retenir

- `kubectl scale` ajuste le nombre de replicas à la volée
- `kubectl set image` lance un **rolling update** (zéro downtime)
- `kubectl rollout undo` permet un **rollback** instantané
- Kubernetes gère tout : scaling, updates, rollbacks

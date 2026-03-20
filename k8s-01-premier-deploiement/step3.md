# Expose ton app avec un Service 🌐

## Le problème

Tes Pods tournent, mais comment y accéder ? Les Pods ont des IPs internes qui changent à chaque recréation. Pas fiable.

Un **Service** donne une **adresse stable** pour accéder à tes Pods, peu importe lesquels tournent derrière.

## Crée un Service

```bash
kubectl expose deployment mon-app --port=80 --type=NodePort
```

- `--port=80` : le port du service (celui de Nginx)
- `--type=NodePort` : rend le service accessible depuis l'extérieur du cluster

## Vérifie le Service

```bash
kubectl get services
```

Tu vois ton service `mon-app` avec un port du type `80:3xxxx/TCP`. Le port `3xxxx` est le **NodePort** — le port sur lequel tu peux accéder depuis l'extérieur.

## Récupère le NodePort et teste

```bash
NODE_PORT=$(kubectl get service mon-app -o jsonpath='{.spec.ports[0].nodePort}')
echo "Ton app est accessible sur le port: $NODE_PORT"
curl http://localhost:$NODE_PORT
```

Tu devrais voir la page d'accueil Nginx ! 🎉

## Les types de Service

| Type | Usage |
|------|-------|
| `ClusterIP` | Accès interne uniquement (défaut) |
| `NodePort` | Accès externe via un port sur chaque nœud |
| `LoadBalancer` | Crée un load balancer cloud (EKS, GKE...) |

## Vérifie le load balancing

Le Service répartit le trafic entre tes Pods. Regarde les endpoints :

```bash
kubectl get endpoints mon-app
```

Tu vois les IPs de tes 2 Pods. Le Service route les requêtes vers l'un ou l'autre automatiquement.

## Ce qu'il faut retenir

- Un **Service** donne une adresse stable à un groupe de Pods
- `NodePort` permet l'accès externe
- Le Service fait du **load balancing** automatique entre les Pods

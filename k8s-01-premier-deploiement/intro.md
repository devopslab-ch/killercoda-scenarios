# Kubernetes — Ton Premier Déploiement ☸️

## C'est quoi Kubernetes ?

Kubernetes (K8s pour les intimes) est un **orchestrateur de containers**. Si Docker Compose gère tes containers en local, Kubernetes les gère **à l'échelle** : plusieurs machines, auto-healing, scaling automatique, rolling updates...

C'est le standard de l'industrie. Tous les clouds le proposent (EKS, GKE, AKS) et c'est une compétence indispensable en DevOps.

## Ce que tu vas faire

1. **Créer** ton premier Pod
2. **Déployer** une app avec un Deployment
3. **Exposer** ton app avec un Service
4. **Scaler** et mettre à jour ton app

## L'environnement

Tu as un cluster Kubernetes à un nœud prêt à l'emploi. `kubectl` est déjà configuré.

Vérifie :

```bash
kubectl cluster-info
kubectl get nodes
```

⏱️ ~25 minutes

C'est parti ! ☸️

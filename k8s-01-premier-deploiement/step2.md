# Déploie avec un Deployment 📦

## Pourquoi un Deployment ?

Un Deployment garantit que ton app **tourne toujours**. Si un Pod crash, Kubernetes en recrée un automatiquement. C'est l'auto-healing.

## Crée un Deployment

```bash
kubectl create deployment mon-app --image=nginx:1.25 --replicas=2
```

Cela crée :
- Un **Deployment** (la config souhaitée)
- Un **ReplicaSet** (garantit le nombre de replicas)
- **2 Pods** (les instances qui tournent)

## Vérifie

```bash
kubectl get deployments
kubectl get replicasets
kubectl get pods
```

Tu devrais voir 2 Pods `mon-app-xxxxx` en `Running`.

## Teste l'auto-healing

Supprime un Pod manuellement :

```bash
kubectl delete pod $(kubectl get pods -l app=mon-app -o jsonpath='{.items[0].metadata.name}')
```

Regarde ce qui se passe :

```bash
kubectl get pods
```

🪄 Un nouveau Pod a été créé automatiquement ! Le Deployment maintient toujours 2 replicas.

## Inspecte le Deployment

```bash
kubectl describe deployment mon-app
```

Regarde la section `Events` — tu vois l'historique des actions de Kubernetes.

## Format YAML

Tu peux aussi voir la config complète en YAML :

```bash
kubectl get deployment mon-app -o yaml
```

C'est ce fichier YAML que tu écrirais dans un vrai projet (Infrastructure as Code). Mais pour apprendre, la ligne de commande suffit !

## Ce qu'il faut retenir

- Un **Deployment** gère le cycle de vie de tes Pods
- `--replicas=N` définit combien d'instances tu veux
- Kubernetes **recrée automatiquement** les Pods qui meurent
- Deployment → ReplicaSet → Pods (hiérarchie)

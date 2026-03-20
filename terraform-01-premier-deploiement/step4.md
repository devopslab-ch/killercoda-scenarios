# Destroy et State 💥

## Comprendre le state

Le `terraform.tfstate` est la **mémoire** de Terraform. Voyons ce qu'il contient :

```bash
cd ~/terraform-lab && terraform show
```

Cette commande montre l'état actuel de toutes tes ressources. Terraform sait exactement :
- Quelles ressources existent
- Leurs propriétés actuelles
- Leurs dépendances

## Lister les ressources

```bash
terraform state list
```

Tu devrais voir `local_file.hello` et `local_file.custom`.

## Détail d'une ressource

```bash
terraform state show local_file.hello
```

## Modifier et re-apply

Change le message et relance :

```bash
terraform apply -auto-approve -var="message=Infrastructure as Code, c'est la vie !"
```

Note que Terraform ne recrée que ce qui a **changé**. C'est le principe de l'**idempotence** : tu peux lancer `apply` 10 fois, le résultat sera toujours le même.

## terraform destroy

Maintenant, nettoyons tout :

```bash
terraform destroy -auto-approve
```

Vérifie que les fichiers ont disparu :

```bash
ls hello.txt output.txt 2>/dev/null || echo "Fichiers supprimés ✅"
```

## Le cycle complet

Tu viens de faire le cycle Terraform complet :

```
init → plan → apply → (modify → plan → apply) → destroy
```

C'est exactement comme ça qu'on gère de l'infra en prod :
- Des serveurs DigitalOcean au lieu de fichiers locaux
- Des clusters Kubernetes au lieu de fichiers texte
- Des bases de données, DNS, load balancers...

Mais la logique est **identique**. 🎯

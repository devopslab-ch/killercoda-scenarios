# Init, Plan, Apply 🚀

## Les 3 commandes magiques

Terraform fonctionne toujours en 3 étapes :

1. **`init`** → Télécharge les providers
2. **`plan`** → Montre ce qui va changer (dry run)
3. **`apply`** → Applique les changements

## terraform init

```bash
cd ~/terraform-lab && terraform init
```

Tu devrais voir "Terraform has been successfully initialized!". Cette commande :
- Télécharge le provider `local`
- Crée le dossier `.terraform/` (cache des providers)
- Crée `.terraform.lock.hcl` (verrouillage des versions)

## terraform plan

```bash
terraform plan
```

Terraform te montre exactement ce qu'il va faire **avant de le faire**. Tu verras :
- `+ create` → une ressource va être créée
- Le détail : quel fichier, quel contenu

C'est le **filet de sécurité** de Terraform. En prod, tu fais TOUJOURS un `plan` avant un `apply`.

## terraform apply

```bash
terraform apply -auto-approve
```

(`-auto-approve` pour pas avoir à taper "yes" — en prod, on le met PAS 😄)

## Vérifie le résultat

```bash
cat hello.txt
```

Tu devrais voir "Hello depuis Terraform !". 🎉

## Le fichier d'état

Terraform a créé un fichier `terraform.tfstate` :

```bash
cat terraform.tfstate | head -20
```

Ce fichier **enregistre l'état actuel de ton infra**. C'est comme ça que Terraform sait ce qui existe déjà et ce qui doit changer. Ne le supprime JAMAIS en prod.

```bash
ls -la ~/terraform-lab/
```

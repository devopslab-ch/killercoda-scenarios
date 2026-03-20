# Terraform — Ton Premier Déploiement 🏗️

## C'est quoi Terraform ?

Terraform, c'est de l'**Infrastructure as Code** (IaC). Au lieu de cliquer dans une console cloud ou taper des commandes à la main, tu décris ton infrastructure dans des fichiers `.tf` et Terraform la crée pour toi.

**Pourquoi c'est game-changer :**
- 📝 Ton infra est **versionnée** (Git)
- 🔄 Reproductible : même config → même résultat
- 👥 Collaborative : review de l'infra comme du code
- 💥 Idempotent : tu peux relancer, ça ne casse rien

## Ce que tu vas faire

1. Écrire ton premier fichier `.tf`
2. Utiliser `terraform init`, `plan` et `apply`
3. Travailler avec les variables et outputs
4. Comprendre `destroy` et le state

## L'environnement

On va d'abord installer Terraform, puis utiliser le **provider local** pour apprendre sans avoir besoin d'un compte cloud.

⏱️ ~25 minutes

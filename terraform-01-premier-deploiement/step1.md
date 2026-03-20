# Ton premier fichier .tf 📄

## Installe Terraform

D'abord, installons Terraform :

```bash
apt-get update && apt-get install -y gnupg software-properties-common
wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | tee /etc/apt/sources.list.d/hashicorp.list
apt-get update && apt-get install -y terraform
```

Vérifie l'installation :

```bash
terraform version
```

## Crée ton projet

```bash
mkdir -p ~/terraform-lab && cd ~/terraform-lab
```

## Ton premier fichier Terraform

Crée `main.tf` :

```bash
cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

provider "local" {}

resource "local_file" "hello" {
  content  = "Hello depuis Terraform !\nCréé automatiquement par IaC."
  filename = "${path.module}/hello.txt"
}
EOF
```

## Décortiquons le fichier

**Le bloc `terraform`** : déclare les providers nécessaires. Ici on utilise le provider `local` qui gère des fichiers locaux — parfait pour apprendre.

**Le bloc `provider`** : configure le provider. Ici, rien de spécial à configurer.

**Le bloc `resource`** : c'est là que ça se passe !
- `local_file` → type de ressource (un fichier local)
- `"hello"` → nom logique dans Terraform
- `content` → le contenu du fichier
- `filename` → où le créer

## La syntaxe HCL

Terraform utilise **HCL** (HashiCorp Configuration Language). C'est ni du JSON, ni du YAML — c'est un langage déclaratif conçu pour l'infra. Tu déclares l'**état souhaité**, et Terraform s'occupe d'y arriver.

Vérifie ton fichier :

```bash
cat ~/terraform-lab/main.tf
```

Tout est prêt pour le prochain step : `init`, `plan`, `apply` ! 🚀

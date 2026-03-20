# Variables et Outputs 🔧

## Les variables

Hardcoder des valeurs, c'est pas terrible. Utilisons des **variables**.

Crée `variables.tf` :

```bash
cat > ~/terraform-lab/variables.tf << 'EOF'
variable "message" {
  description = "Le message à écrire dans le fichier"
  type        = string
  default     = "Hello depuis Terraform avec des variables !"
}

variable "filename" {
  description = "Le nom du fichier de sortie"
  type        = string
  default     = "output.txt"
}
EOF
```

## Utilise les variables

Modifie `main.tf` pour utiliser les variables :

```bash
cat > ~/terraform-lab/main.tf << 'EOF'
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
  content  = var.message
  filename = "${path.module}/hello.txt"
}

resource "local_file" "custom" {
  content  = "Fichier : ${var.filename}\nMessage : ${var.message}\nCréé par Terraform."
  filename = "${path.module}/${var.filename}"
}
EOF
```

## Les outputs

Crée `outputs.tf` pour afficher des infos après l'apply :

```bash
cat > ~/terraform-lab/outputs.tf << 'EOF'
output "hello_content" {
  description = "Contenu du fichier hello"
  value       = local_file.hello.content
}

output "custom_filename" {
  description = "Chemin du fichier custom"
  value       = local_file.custom.filename
}

output "files_created" {
  description = "Nombre de fichiers gérés"
  value       = 2
}
EOF
```

## Applique

```bash
cd ~/terraform-lab && terraform apply -auto-approve
```

Tu verras les **Outputs** s'afficher à la fin. Tu peux aussi les revoir avec :

```bash
terraform output
```

## Override une variable

Tu peux passer une valeur différente :

```bash
terraform apply -auto-approve -var="message=Salut la Suisse !"
```

Vérifie :

```bash
cat ~/terraform-lab/hello.txt
```

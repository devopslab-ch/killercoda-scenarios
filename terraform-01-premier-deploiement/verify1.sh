#!/bin/bash
# Vérifie que Terraform est installé et que main.tf existe
terraform version > /dev/null 2>&1 && [ -f ~/terraform-lab/main.tf ]

#!/bin/bash
# Vérifie que terraform apply a été lancé et hello.txt existe
[ -f ~/terraform-lab/hello.txt ] && [ -f ~/terraform-lab/terraform.tfstate ]

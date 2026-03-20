#!/bin/bash
# Vérifie que l'utilisateur a lancé docker images et docker ps -a
# On vérifie simplement que les images sont présentes (preuve qu'il a exploré)
docker images --format '{{.Repository}}' | grep -q "ubuntu"

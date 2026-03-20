#!/bin/bash
# Vérifie que l'image mon-app:v1 existe et que le container tourne
docker images | grep -q "mon-app" && docker ps | grep -q "mon-serveur"

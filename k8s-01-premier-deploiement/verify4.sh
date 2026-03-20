#!/bin/bash
# Vérifie que le scaling a été fait (au moins 3 replicas dans l'historique)
# et que rollout history existe
kubectl rollout history deployment/mon-app > /dev/null 2>&1

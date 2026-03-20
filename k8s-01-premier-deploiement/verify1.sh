#!/bin/bash
# Vérifie qu'un pod nginx a été créé (ou qu'il y a eu un pod mon-nginx)
kubectl get pods 2>/dev/null | grep -qE "(mon-nginx|mon-app)" || kubectl get pods -a 2>/dev/null | grep -q "mon-nginx"

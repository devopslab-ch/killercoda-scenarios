#!/bin/bash
# Vérifie que le service mon-app existe et est de type NodePort
kubectl get service mon-app -o jsonpath='{.spec.type}' 2>/dev/null | grep -q "NodePort"

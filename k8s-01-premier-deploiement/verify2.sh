#!/bin/bash
# Vérifie que le deployment mon-app existe et a au moins 2 replicas ready
kubectl get deployment mon-app -o jsonpath='{.status.readyReplicas}' 2>/dev/null | grep -qE "[2-9]"

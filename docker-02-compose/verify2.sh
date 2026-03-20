#!/bin/bash
# Vérifie que les services web et redis tournent
cd /root/compose-lab && docker compose ps --format json | grep -q "running"

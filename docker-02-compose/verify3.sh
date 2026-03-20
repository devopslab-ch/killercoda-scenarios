#!/bin/bash
# Vérifie que PostgreSQL tourne et est accessible
cd /root/compose-lab && docker compose exec -T db psql -U devops -d myapp -c "SELECT 1;" > /dev/null 2>&1

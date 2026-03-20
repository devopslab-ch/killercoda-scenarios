#!/bin/bash
# Vérifie que les volumes sont configurés dans docker-compose.yml
cd /root/compose-lab && grep -q "volumes:" docker-compose.yml && grep -q "pg-data" docker-compose.yml

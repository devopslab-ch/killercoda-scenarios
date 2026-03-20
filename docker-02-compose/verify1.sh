#!/bin/bash
# Vérifie que docker-compose.yml, app.py et Dockerfile existent
test -f /root/compose-lab/docker-compose.yml && test -f /root/compose-lab/app.py && test -f /root/compose-lab/Dockerfile

#!/bin/bash
# Vérifie que hello-world a été lancé et qu'ubuntu a été pull
docker images | grep -q "hello-world" && docker images | grep -q "ubuntu"

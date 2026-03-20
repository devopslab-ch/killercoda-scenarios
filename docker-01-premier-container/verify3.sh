#!/bin/bash
# Vérifie que le Dockerfile et app.py existent
test -f /root/mon-app/Dockerfile && test -f /root/mon-app/app.py && grep -q "FROM python:3.11-slim" /root/mon-app/Dockerfile

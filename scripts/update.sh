#!/bin/bash
echo "Pi-hole Update..."
docker compose pull
docker compose up -d
docker image prune -f
echo "Update abgeschlossen!"
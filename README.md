# Pi-hole Homelab

Netzwerkweiter Werbeblocker auf einem Ugreen DXP2800 NAS als Docker Container.

## Stack

| Komponente | Version      |
|------------|--------------|
| Pi-hole    | v6.x         |
| Docker     | via UGOS Pro |
| Host       | Ugreen DXP2800 NAS |

## Schnellstart

    git clone https://github.com/wnrth/pihole-homelab.git
    cd pihole-homelab
    cp .env.example .env
    docker compose up -d

Web-Interface: http://NAS-IP:8080/admin

## Dokumentation

- docs/setup.md
- docs/troubleshooting.md

## Scripts

| Script              | Beschreibung          |
|---------------------|-----------------------|
| scripts/backup.sh   | Sichert Konfiguration |
| scripts/update.sh   | Aktualisiert Container |
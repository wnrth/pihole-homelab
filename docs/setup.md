# Setup-Anleitung

## Voraussetzungen

- Ugreen DXP2800 mit UGOS Pro
- Docker aktiviert im UGOS Pro App-Center
- SSH-Zugriff temporär aktivieren

## Schritt 1 - Repo klonen

    git clone https://github.com/wnrth/pihole-homelab.git
    cd pihole-homelab

## Schritt 2 - Passwort setzen

Im UGOS Pro Docker Interface die docker-compose.yml bearbeiten
und FTLCONF_webserver_api_password setzen.

## Schritt 3 - Container starten

Im UGOS Pro Docker Interface:
1. Projekt -> Erstellen
2. docker-compose.yml Inhalt einfügen
3. Deployen

## Schritt 4 - dnsmasq deaktivieren

UGOS Pro hat einen eigenen dnsmasq der Port 53 blockiert.
SSH aktivieren und ausfuehren:

    sudo systemctl stop dnsmasq
    sudo systemctl disable dnsmasq
    sudo docker restart pihole

## Schritt 5 - FRITZ!Box DNS einstellen

Heimnetz -> Netzwerk -> DNS:
- Bevorzugter DNS: NAS-IP
- Alternativer DNS: 9.9.9.9 (Quad9)
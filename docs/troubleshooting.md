# Troubleshooting

## Port 53 belegt

UGOS Pro hat einen eigenen dnsmasq der Port 53 blockiert.

Loesung:

    sudo systemctl stop dnsmasq
    sudo systemctl disable dnsmasq
    sudo docker restart pihole

## Container startet nicht

    docker logs pihole

## Passwort vergessen

Im UGOS Pro Docker Interface:
Projekt -> pihole -> Bearbeiten -> Passwort in docker-compose.yml aendern -> Neu bereitstellen

## DNS antwortet nicht

    nslookup google.com NAS-IP
    sudo docker restart pihole
#!/usr/bin/env bash
cd "$(dirname "$0")"

if hash docker-compose 2>/dev/null; then
    docker-compose exec --user www-data -w /var/www/html php bash --rcfile /home/www-data/.bashrc
else
    docker compose exec --user www-data -w /var/www/html php bash --rcfile /home/www-data/.bashrc
fi

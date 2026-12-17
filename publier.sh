#!/bin/bash
# Envoie le site The Ball vers GitHub (et donc vers le lien en ligne).
# Utilisation : bash publier.sh "ce que j'ai changé"
cd "$(dirname "$0")" || exit 1
[ -d .git ] || git init -q -b main
git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/nathanmoitie/theball-apercu.git
git add -A
git commit -m "${1:-Mise à jour du site}" || echo "Rien de nouveau à envoyer."
git push -u origin main && echo "Terminé. Le site se met à jour d'ici 1 à 2 minutes."

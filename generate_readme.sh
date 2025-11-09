#!/bin/bash

SCRIPT_FILE="guessinggame.sh"
README_FILE="README.md"
DATE=$(date)
LINES=$(wc -l < "$SCRIPT_FILE")

echo "# Jeu de devinette : guessinggame.sh" > "$README_FILE"
echo "" >> "$README_FILE"
echo "Date et heure de génération : $DATE" >> "$README_FILE"
echo "" >> "$README_FILE"
echo "Nombre de lignes dans $SCRIPT_FILE : $LINES" >> "$README_FILE"
echo "" >> "$README_FILE"
echo "Ce projet permet à l'utilisateur de deviner le nombre de fichiers dans le répertoire actuel via un script Bash." >> "$README_FILE"

echo "README.md généré avec succès !"

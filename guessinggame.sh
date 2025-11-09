#!/bin/bash

# guessinggame.sh
# Ce script permet à l'utilisateur de deviner le nombre de fichiers dans le répertoire actuel.

# Fonction pour compter le nombre de fichiers
count_files() {
    echo $(ls -1 | wc -l)
}

# Fonction principale du jeu
play_game() {
    local num_files=$(count_files)
    local guess=-1

    echo "Bienvenue dans le jeu de devinette !"
    echo "Pouvez-vous deviner combien de fichiers se trouvent dans le répertoire actuel ?"

    while [[ $guess -ne $num_files ]]; do
        read -p "Entrez votre estimation : " guess

        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Veuillez entrer un nombre valide."
            continue
        fi

        if [[ $guess -lt $num_files ]]; then
            echo "Trop bas ! Essayez encore."
        elif [[ $guess -gt $num_files ]]; then
            echo "Trop haut ! Essayez encore."
        else
            echo "Félicitations ! Vous avez deviné le bon nombre de fichiers : $num_files."
        fi
    done
}

# Lancement du jeu
play_game

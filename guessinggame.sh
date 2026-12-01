#!/usr/bin/env bash

function get_file_count {
  local count=$(find . -maxdepth 1 -type f | wc -l)
  echo "$count"
}

correct_count=$(get_file_count)
user_guess=0

echo "Bienvenue dans le jeu de devinettes !"
echo "Pouvez-vous deviner combien de fichiers se trouvent dans le répertoire actuel ?"

while [[ $user_guess -ne $correct_count ]]
do
  echo -n "Entrez votre estimation : "
  read user_guess

  if ! [[ "$user_guess" =~ ^[0-9]+$ ]]; then
    echo "Veuillez entrer un nombre entier valide."
    continue
  fi

  if [[ $user_guess -gt $correct_count ]]; then
    echo "Votre estimation est trop élevée. Essayez encore."
  elif [[ $user_guess -lt $correct_count ]]; then
    echo "Votre estimation est trop basse. Essayez encore."
  fi
done

echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers : $correct_count."

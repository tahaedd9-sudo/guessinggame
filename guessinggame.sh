#!/usr/bin/env bash
# File: guessinggame.sh

count_files() {
  ls -1 | wc -l
}

file_count=$(count_files)
guess=-1

echo "How many files are in the current directory?"

while [[ $guess -ne $file_count ]]
do
  read -r -p "Enter your guess: " guess

  if ! [[ "$guess" =~ ^[0-9]+$ ]]
  then
    echo "Please enter a non-negative integer."
  elif [[ $guess -lt $file_count ]]
  then
    echo "Your guess is too low. Try again."
  elif [[ $guess -gt $file_count ]]
  then
    echo "Your guess is too high. Try again."
  else
    echo "Congratulations! You guessed the correct number of files ($file_count)."
  fi
done

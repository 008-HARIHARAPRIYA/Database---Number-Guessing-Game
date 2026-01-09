#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -q -c"

# Prompt for username
echo "Enter your username:"
read USERNAME

# Escape single quotes in username for SQL
ESCAPED_USERNAME=$(echo "$USERNAME" | sed "s/'/''/g")

# Check if user exists
USER_DATA=$($PSQL "SELECT games_played, best_game FROM users WHERE username='$ESCAPED_USERNAME'")

if [[ -z $USER_DATA ]]; then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  $PSQL "INSERT INTO users(username) VALUES('$ESCAPED_USERNAME')"
else
  GAMES_PLAYED=$(echo $USER_DATA | cut -d'|' -f1)
  BEST_GAME_DB=$(echo $USER_DATA | cut -d'|' -f2)
  # Prepare display value for best_game (show 0 if NULL)
  if ! [[ $BEST_GAME_DB =~ ^[0-9]+$ ]]; then
    DISPLAY_BEST=0
  else
    DISPLAY_BEST=$BEST_GAME_DB
  fi
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $DISPLAY_BEST guesses."
fi

# Generate secret number
if [[ -n "$TEST_SECRET" ]]; then
  SECRET=$TEST_SECRET
else
  SECRET=$(( RANDOM % 1000 + 1 ))
fi

# Start guessing
echo "Guess the secret number between 1 and 1000:"
GUESS_COUNT=0
while true; do
  # Read guess; if read fails (EOF), exit to avoid infinite loop
  if ! read GUESS; then
    exit
  fi

  # Validate integer
  if ! [[ $GUESS =~ ^[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
    continue
  fi

  (( GUESS_COUNT++ ))

  if (( GUESS == SECRET )); then
    echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET. Nice job!"

    # Update database: increment games_played and possibly best_game
    if [[ -z $USER_DATA ]]; then
      # New user (inserted earlier) — set best_game
      $PSQL "UPDATE users SET games_played=games_played+1, best_game=$GUESS_COUNT WHERE username='$ESCAPED_USERNAME'"
    else
      # If best_game in DB is NULL or this is a better score, update best_game
      if ! [[ $BEST_GAME_DB =~ ^[0-9]+$ ]]; then
        $PSQL "UPDATE users SET games_played=games_played+1, best_game=$GUESS_COUNT WHERE username='$ESCAPED_USERNAME'"
      elif [[ $GUESS_COUNT -lt $BEST_GAME_DB ]]; then
        $PSQL "UPDATE users SET games_played=games_played+1, best_game=$GUESS_COUNT WHERE username='$ESCAPED_USERNAME'"
      else
        $PSQL "UPDATE users SET games_played=games_played+1 WHERE username='$ESCAPED_USERNAME'"
      fi
    fi

    break
  elif (( GUESS > SECRET )); then
    echo "It's lower than that, guess again:"
  else
    echo "It's higher than that, guess again:"
  fi

done

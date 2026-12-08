#!/usr/bin/env bash

# ==============================================
# Bash Battle: Rock, Paper, Scissors
# A command-line game for one player vs. computer
# ==============================================

# Scores and game statistics start at zero.
player_score=0
computer_score=0
ties=0
total_rounds=0
win_streak=0
best_streak=0

# ANSI colors make the result easier to read.
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
CYAN='\033[0;36m'
RESET='\033[0m'

# Command substitution stores the date command's output in a variable.
game_started=$(date '+%Y-%m-%d %H:%M:%S')

# Convert a number into its matching choice name.
choice_name() {
    case "$1" in
        1) echo "Rock" ;;
        2) echo "Paper" ;;
        3) echo "Scissors" ;;
        *) echo "Unknown" ;;
    esac
}

# Show the current score after each completed round.
show_score() {
    echo
    echo "------------- SCORE -------------"
    echo "You:      $player_score"
    echo "Computer: $computer_score"
    echo "Ties:     $ties"
    echo "---------------------------------"
    echo
}

# Welcome screen.
echo "========================================"
echo "       ROCK PAPER SCISSORS: BASH BATTLE"
echo "========================================"
echo "Game started: $game_started"
echo

# Keep playing until the player chooses Q or input ends.
while true; do
    echo "Choose your weapon:"
    echo "  1) Rock"
    echo "  2) Paper"
    echo "  3) Scissors"
    echo "  Q) Quit"
    echo

    # Read one choice. If input ends (EOF), leave the game cleanly.
    if ! read -r -p "Your choice: " player_choice; then
        echo
        echo "No more input received. Ending the game."
        break
    fi

    # Normalize the input so q and Q both work.
    player_choice=${player_choice,,}

    # Let the player quit before starting another round.
    if [[ "$player_choice" == "q" ]]; then
        break
    fi

    # Check that the choice is one of the three valid options.
    if [[ "$player_choice" != "1" && "$player_choice" != "2" && "$player_choice" != "3" ]]; then
        echo "Invalid choice. Enter 1, 2, 3, or Q to quit."
        echo
        continue
    fi

    # Pick a random number from 1 through 3 for the computer.
    computer_choice=$(( RANDOM % 3 + 1 ))

    # Convert both numbers into readable names using the case function.
    player_name=$(choice_name "$player_choice")
    computer_name=$(choice_name "$computer_choice")

    echo
    echo "You chose:      $player_name"
    echo "Computer chose: $computer_name"
    echo

    # Count this as a completed round.
    ((total_rounds += 1))

    # Compare choices and update the appropriate score.
    if (( player_choice == computer_choice )); then
        echo -e "${YELLOW}It's a tie!${RESET}"
        ((ties += 1))
        win_streak=0
    elif (( (player_choice == 1 && computer_choice == 3) || \
            (player_choice == 2 && computer_choice == 1) || \
            (player_choice == 3 && computer_choice == 2) )); then
        echo -e "${GREEN}You win this round!${RESET}"
        ((player_score += 1))
        ((win_streak += 1))

        # Save the longest winning streak reached so far.
        if (( win_streak > best_streak )); then
            best_streak=$win_streak
        fi

        if (( win_streak == 3 )); then
            echo -e "${CYAN}Three-win streak! The terminal fears you!${RESET}"
        elif (( win_streak > 3 )); then
            echo -e "${CYAN}${win_streak} wins in a row! Keep it going!${RESET}"
        fi
    else
        echo -e "${RED}The computer wins this round.${RESET}"
        ((computer_score += 1))
        win_streak=0
        echo 'Computer: "You got lucky. My CPU was distracted."'
    fi


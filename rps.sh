
#!/usr/bin/env bash

# ==============================================
# Bash Battle: Rock, Paper, Scissors
# ==============================================

# Initialize scores and statistics.
player_score=0
computer_score=0
ties=0
total_rounds=0
win_streak=0
best_streak=0

# Terminal colors.
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
CYAN='\033[0;36m'
RESET='\033[0m'

# Store the game start time.
game_started=$(date '+%Y-%m-%d %H:%M:%S')

# Convert numbers into choice names.
choice_name() {
    case "$1" in
        1) echo "Rock" ;;
        2) echo "Paper" ;;
        3) echo "Scissors" ;;
        *) echo "Unknown" ;;
    esac
}

# Display the current score.
show_score() {
    echo
    echo "------------- SCORE -------------"
    echo "You:      $player_score"
    echo "Computer: $computer_score"
    echo "Ties:     $ties"
    echo "---------------------------------"
    echo
}

# Display the welcome screen.
clear
echo "========================================"
echo "       ROCK PAPER SCISSORS: BASH BATTLE"
echo "========================================"
echo "Game started: $game_started"
echo

# Main game loop.
while true; do
    echo "Choose your weapon:"
    echo "  1) Rock"
    echo "  2) Paper"
    echo "  3) Scissors"
    echo "  Q) Quit"
    echo

    # Get the player's choice.
    if ! read -r -p "Your choice: " player_choice; then
        echo
        echo "Input ended. Closing the game."
        break
    fi

    # Convert input to lowercase.
    player_choice=${player_choice,,}

    # Allow the player to quit.
    if [[ "$player_choice" == "q" ]]; then
        break
    fi

    # Validate the player's choice.
    if [[ "$player_choice" != "1" && "$player_choice" != "2" && "$player_choice" != "3" ]]; then
        echo "Invalid choice. Please enter 1, 2, 3, or Q."
        echo
        continue
    fi

    # Generate the computer's random choice.
    computer_choice=$(( RANDOM % 3 + 1 ))

    # Convert both choices into names.
    player_name=$(choice_name "$player_choice")
    computer_name=$(choice_name "$computer_choice")

    echo
    echo "You chose:      $player_name"
    echo "Computer chose: $computer_name"
    echo

    # Add one to the completed round count.
    ((total_rounds += 1))

    # Determine the round winner.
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

        # Track the player's best winning streak.
        if (( win_streak > best_streak )); then
            best_streak=$win_streak
        fi

        if (( win_streak == 3 )); then
            echo -e "${CYAN}Three wins in a row! Great job!${RESET}"
        elif (( win_streak > 3 )); then
            echo -e "${CYAN}${win_streak} wins in a row! Keep going!${RESET}"
        fi

    else
        echo -e "${RED}The computer wins this round.${RESET}"
        ((computer_score += 1))
        win_streak=0
    fi

    # Show the updated score.
    show_score

done

# ==============================================
# FINAL GAME STATISTICS
# ==============================================

echo
echo "========================================"
echo "              FINAL RESULTS"
echo "========================================"

echo "Game started:       $game_started"
echo "Total rounds:       $total_rounds"
echo "Your wins:          $player_score"
echo "Computer wins:      $computer_score"
echo "Ties:               $ties"
echo "Best win streak:    $best_streak"

# Calculate the player's win percentage.
if (( total_rounds > 0 )); then
    win_percentage=$(( player_score * 100 / total_rounds ))
else
    win_percentage=0
fi

echo "Win percentage:     ${win_percentage}%"
echo "========================================"

# Announce the overall winner.
if (( player_score > computer_score )); then
    echo -e "${GREEN}YOU ARE THE BASH BATTLE CHAMPION!${RESET}"
elif (( computer_score > player_score )); then
    echo -e "${RED}The computer wins this battle!${RESET}"
else
    echo -e "${YELLOW}It's an even match!${RESET}"
fi

echo
echo "Thanks for playing Bash Battle!"

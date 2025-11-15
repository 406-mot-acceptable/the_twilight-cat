#!/bin/bash
# Waybar Cat Pet Animation
# Made by MoTTY

# Array of cat states
states=(
    "🐱"   # Normal
    "😺"   # Happy  
    "😸"   # Grinning
    "😻"   # Heart eyes
    "😼"   # Smirk
    "😽"   # Kissing
    "🙀"   # Surprised
    "😿"   # Crying
    "😾"   # Pouting
)

# Pick random cat or cycle
index=$(( RANDOM % ${#states[@]} ))
cat="${states[$index]}"

# Different tooltips for different states
case "$cat" in
    "🐱") tooltip="Cat is vibing" ;;
    "😺") tooltip="Cat is happy!" ;;
    "😸") tooltip="Cat is excited!" ;;
    "😻") tooltip="Cat loves you!" ;;
    "😼") tooltip="Cat is plotting..." ;;
    "😽") tooltip="Cat sends kisses" ;;
    "🙀") tooltip="Cat is shocked!" ;;
    "😿") tooltip="Cat needs pets" ;;
    "😾") tooltip="Cat is grumpy" ;;
    *) tooltip="Cat" ;;
esac

# Output JSON for waybar
echo "{\"text\":\"$cat\", \"tooltip\":\"$tooltip\", \"class\":\"cat-pet\"}"

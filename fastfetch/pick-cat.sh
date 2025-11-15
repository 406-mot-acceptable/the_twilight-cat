#!/bin/bash
# Pick and display a rotating cat for fastfetch
# Made by MoTTY

if [ -f ~/.cache/last-cat-index ]; then
    last_index=$(cat ~/.cache/last-cat-index)
    index=$(( (last_index + 1) % 8 ))
else
    index=0
fi

echo "$index" > ~/.cache/last-cat-index

# Set the logo file for fastfetch to use
cat_file="$HOME/.config/fastfetch/cats/cat${index}.txt"
if [ -f "$cat_file" ]; then
    cat "$cat_file"
fi

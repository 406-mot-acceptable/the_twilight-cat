#!/bin/bash
# Rotating Cat ASCII - Twilight Cat Theme
# Made by MoTTY

# Pick a random cat based on rotation
if [ -f ~/.cache/last-cat-index ]; then
    last_index=$(cat ~/.cache/last-cat-index)
    index=$(( (last_index + 1) % 8 ))
else
    index=0
fi

echo "$index" > ~/.cache/last-cat-index

# Output the selected cat ASCII
case $index in
    0)
        cat << 'EOF'
   /\_/\
  ( o.o )
   > ^ <
  /|   |\
 (_|   |_)
EOF
        ;;
    1)
        cat << 'EOF'
   /\___/\
  (  o o  )
  (  =^=  )
   (        )
   (         )
    (         )))))))))
EOF
        ;;
    2)
        cat << 'EOF'
      |\      _,,,---,,_
 ZZZzz /,`.-'`    -.  ;-;;,_
      |,4-  ) )-,_. ,\ (  `'-'
     '---''(_/--'  `-'\_)
EOF
        ;;
    3)
        cat << 'EOF'
  /\_/\
 ( ^.^ )_/
  \"/  \"/
  ( (  ) )
EOF
        ;;
    4)
        cat << 'EOF'
    ,_     _,
    |\\_,-~/
    / _  _ |
   (  @  @ )
    \  _T_/
    /   ^  \
   (  \___/ )
EOF
        ;;
    5)
        cat << 'EOF'
      ᓚᘏᗢ
   Made by MoTTY
EOF
        ;;
    6)
        cat << 'EOF'
   |\---/|
   | ,_, |
    \_`_/-..----.
 ___/ `   ' ,""+ \
(__..'   __\    |`.___.'
  (_,...'___,`.__.'____)
EOF
        ;;
    7)
        cat << 'EOF'
  ╱|、
(˚ˎ 。7
 |、˜〵
 じしˍ,)ノ
EOF
        ;;
esac

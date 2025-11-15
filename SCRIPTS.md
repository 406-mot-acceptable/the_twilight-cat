# Scripts Documentation - Twilight Cat Theme

Documentation for all custom scripts used in the Twilight Cat theme.

## Table of Contents
- [Waybar Scripts](#waybar-scripts)
  - [network-status.sh](#network-statussh)
  - [cat-pet.sh](#cat-petsh)
- [Fastfetch Scripts](#fastfetch-scripts)
  - [rotating-cat.sh](#rotating-catsh)

---

## Waybar Scripts

Scripts located in `~/.config/waybar/`

### network-status.sh

**Location**: `~/.config/waybar/network-status.sh`
**Purpose**: Display comprehensive network status in Waybar
**Update Interval**: 5 seconds
**Output Format**: JSON

#### What It Shows

1. **WARP VPN Status**
   - Connected: "WARP ✓" (green)
   - Disconnected: "WARP ✗" (red/amber)

2. **Cloudflare Ping** (1.1.1.1)
   - Shows latency in milliseconds
   - Color coded: <30ms (green), 30-100ms (yellow), >100ms (red)

3. **Router Ping** (192.168.101.1)
   - Local network latency
   - Checks connection to gateway

4. **Work VPN Status**
   - Checks if work VPN interface is active
   - Shows "VPN ✓" or "VPN ✗"

5. **Bandwidth**
   - Download speed: ↓ X.X MB/s
   - Upload speed: ↑ X.X MB/s

#### Output Structure

```json
{
    "text": "WARP ✓ | CF: 12ms | RTR: 2ms | VPN ✗ | ↓ 1.2MB/s ↑ 0.3MB/s",
    "tooltip": "Network Status\nWARP: Connected\nCloudflare: 12ms\nRouter: 2ms\nWork VPN: Disconnected\nDownload: 1.2 MB/s\nUpload: 0.3 MB/s",
    "class": "network-status"
}
```

#### How It Works

```bash
#!/bin/bash

# Check WARP status
warp_status=$(warp-cli status 2>/dev/null | grep -i "status:" | awk '{print $2}')

# Ping Cloudflare
cf_ping=$(ping -c 1 -W 1 1.1.1.1 2>/dev/null | grep "time=" | awk -F'time=' '{print $2}' | awk '{print $1}')

# Ping Router
router_ping=$(ping -c 1 -W 1 192.168.101.1 2>/dev/null | grep "time=" | awk -F'time=' '{print $2}' | awk '{print $1}')

# Check Work VPN
vpn_status=$(ip link show | grep -i "tun0\|vpn" >/dev/null && echo "Connected" || echo "Disconnected")

# Get bandwidth (using vnstat or similar)
bandwidth=$(vnstat -tr 5 2>/dev/null | grep "rx:" | awk '{print $2}')

# Build JSON output
echo "{\"text\":\"$text\", \"tooltip\":\"$tooltip\", \"class\":\"network-status\"}"
```

#### Dependencies

- `warp-cli` - Cloudflare WARP VPN client
- `ping` - Network diagnostic tool (coreutils)
- `curl` - For API calls (optional)
- `awk` - Text processing

#### Customization

**Change ping targets**:
```bash
# European server
eu_ping=$(ping -c 1 -W 1 8.8.8.8 2>/dev/null | ...)

# Custom server
custom_ping=$(ping -c 1 -W 1 your.server.com 2>/dev/null | ...)
```

**Add more checks**:
```bash
# DNS resolution test
dns_test=$(dig +short google.com @1.1.1.1 >/dev/null && echo "✓" || echo "✗")

# External IP
external_ip=$(curl -s ifconfig.me)
```

**Modify thresholds**:
```bash
# Change color coding thresholds
if [ "$ping_ms" -lt 20 ]; then  # Was 30
    class="good"
elif [ "$ping_ms" -lt 80 ]; then  # Was 100
    class="medium"
else
    class="poor"
fi
```

#### Troubleshooting

**Script not executing**:
```bash
# Check permissions
ls -l ~/.config/waybar/network-status.sh
# Should show: -rwxr-xr-x

# Make executable
chmod +x ~/.config/waybar/network-status.sh
```

**WARP status not showing**:
```bash
# Check if warp-cli is installed
which warp-cli

# Test warp-cli manually
warp-cli status

# Install if missing (Arch)
yay -S cloudflare-warp-bin
```

**No output in Waybar**:
```bash
# Test script manually
~/.config/waybar/network-status.sh

# Check JSON validity
~/.config/waybar/network-status.sh | jq .

# Check waybar config
grep "network-status" ~/.config/waybar/config
```

---

### cat-pet.sh

**Location**: `~/.config/waybar/cat-pet.sh`
**Purpose**: Animated cat emoji "pet" in Waybar
**Update Interval**: 3 seconds
**Output Format**: JSON

#### What It Does

Cycles through different cat emoji expressions to create an "animated pet" in the status bar.

#### Cat States

```bash
states=(
    "🐱"  # Cat face
    "😺"  # Grinning cat
    "😸"  # Grinning cat with smiling eyes
    "😻"  # Smiling cat with heart eyes
    "😼"  # Cat with wry smile
    "😽"  # Kissing cat
    "🙀"  # Weary cat
    "😿"  # Crying cat
    "😾"  # Pouting cat
)
```

#### Output Structure

```json
{
    "text": "😺",
    "tooltip": "Happy cat!",
    "class": "cat-pet"
}
```

#### Full Script

```bash
#!/bin/bash

# Cat emoji states
states=("🐱" "😺" "😸" "😻" "😼" "😽" "🙀" "😿" "😾")

# Pick random state
index=$(( RANDOM % ${#states[@]} ))
cat="${states[$index]}"

# Set tooltip based on state
case $cat in
    "🐱") tooltip="Cat is watching..." ;;
    "😺") tooltip="Happy cat!" ;;
    "😸") tooltip="Cat is grinning!" ;;
    "😻") tooltip="Cat loves you!" ;;
    "😼") tooltip="Mischievous cat!" ;;
    "😽") tooltip="Cat says hi!" ;;
    "🙀") tooltip="Cat is surprised!" ;;
    "😿") tooltip="Cat is sad :(" ;;
    "😾") tooltip="Grumpy cat!" ;;
esac

# Output JSON
echo "{\"text\":\"$cat\", \"tooltip\":\"$tooltip\", \"class\":\"cat-pet\"}"
```

#### Customization

**Add more cats**:
```bash
states=(
    "🐱" "😺" "😸" "😻" "😼" "😽" "🙀" "😿" "😾"
    "🐈" "🐈‍⬛"  # Add black cat!
)
```

**Change update speed**:
Edit `~/.config/waybar/config`:
```json
"custom/cat-pet": {
    "interval": 5,  // Slower (default: 3)
}
```

**Make it sequential instead of random**:
```bash
# Read last index from cache
if [ -f ~/.cache/cat-pet-index ]; then
    last_index=$(cat ~/.cache/cat-pet-index)
    index=$(( (last_index + 1) % ${#states[@]} ))
else
    index=0
fi
echo "$index" > ~/.cache/cat-pet-index

# Rest of script...
```

**Add click actions**:
Edit `~/.config/waybar/config`:
```json
"custom/cat-pet": {
    "exec": "~/.config/waybar/cat-pet.sh",
    "on-click": "notify-send 'Meow!' 'You pet the cat! 🐱'",
    "on-right-click": "catfetch"
}
```

#### Styling

In `~/.config/waybar/style.css`:
```css
#custom-cat-pet {
    font-size: 18px;
    padding: 0 8px;
    background: transparent;
    transition: font-size 0.2s ease;
}

#custom-cat-pet:hover {
    font-size: 22px;  /* Cat grows when you hover! */
}
```

---

## Fastfetch Scripts

Scripts located in `~/.config/fastfetch/`

### rotating-cat.sh

**Location**: `~/.config/fastfetch/rotating-cat.sh`
**Purpose**: Display rotating ASCII cat art with system info
**Usage**: `catfetch` alias or direct execution
**State File**: `~/.cache/last-cat-index`

#### What It Does

Displays a different ASCII cat artwork each time you open a terminal, cycling through 8 different designs.

#### How It Works

1. Reads last displayed cat index from cache
2. Increments index (wraps at 8)
3. Displays selected cat ASCII art
4. Saves new index for next time

#### Cat Collection

**Cat 0**: Classic sitting cat
```
   /\_/\
  ( o.o )
   > ^ <
  /|   |\
 (_|   |_)
```

**Cat 1**: Fat cat with tail
```
   /\___/\
  (  o o  )
  (  =^=  )
   (        )
   (         )
    (         )))))))))
```

**Cat 2**: Sleeping cat
```
      |\      _,,,---,,_
 ZZZzz /,`.-'`    -.  ;-;;,_
      |,4-  ) )-,_. ,\ (  `'-'
     '---''(_/--'  `-'\_)
```

**Cat 3**: Waving cat
```
  /\_/\
 ( ^.^ )_/
  \"/  \"/
  ( (  ) )
```

**Cat 4**: Round cat with big eyes
```
    ,_     _,
    |\\_,-~/
    / _  _ |
   (  @  @ )
    \  _T_/
    /   ^  \
   (  \___/ )
```

**Cat 5**: Signature cat (ᓚᘏᗢ)
```
      ᓚᘏᗢ
   Made by MoTTY
```

**Cat 6**: Lying cat
```
   |\---/|
   | ,_, |
    \_`_/-..----.
 ___/ `   ' ,""+ \
(__..'   __\    |`.___.
  (_,...'___,`.__.'____)
```

**Cat 7**: Cute minimalist cat
```
  ╱|、
(˚ˎ 。7
 |、˜〵
 じしˍ,)ノ
```

#### Full Script

```bash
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
    # ... (other cats)
esac
```

#### Usage

**As alias** (recommended):
```bash
# In ~/.zshrc or ~/.bashrc
alias catfetch='~/.config/fastfetch/rotating-cat.sh && fastfetch --logo none'

# Then use:
catfetch
```

**Direct execution**:
```bash
~/.config/fastfetch/rotating-cat.sh
```

**With fastfetch**:
```bash
~/.config/fastfetch/rotating-cat.sh && fastfetch --logo none
```

#### Customization

**Add your own cat**:
```bash
    8)
        cat << 'EOF'
  YOUR ASCII ART HERE
EOF
        ;;
```

Don't forget to update the modulo: `index=$(( (last_index + 1) % 9 ))`

**Make it truly random**:
```bash
# Replace rotation logic with:
index=$(( RANDOM % 8 ))
# Remove cache file logic
```

**Add colors**:
```bash
    0)
        cat << 'EOF'
   \033[33m/\_/\\033[0m      # Yellow ears
  \033[33m( \033[36mo.o \033[33m)\033[0m  # Cyan eyes
   \033[33m> ^ <\033[0m
EOF
        ;;
```

**Reset rotation**:
```bash
# Start from cat 0 again
rm ~/.cache/last-cat-index
```

#### Integration with Fastfetch

In `~/.config/fastfetch/config.jsonc`:
```json
{
  "logo": {
    "type": "file-raw",
    "source": "~/.config/fastfetch/rotating-cat.sh"
  }
}
```

**Note**: Due to fastfetch limitations, using the `catfetch` alias is more reliable.

#### Troubleshooting

**Cat not rotating**:
```bash
# Check cache file
ls -la ~/.cache/last-cat-index
cat ~/.cache/last-cat-index

# Reset cache
rm ~/.cache/last-cat-index

# Test script
~/.config/fastfetch/rotating-cat.sh
```

**Same cat shows every time**:
```bash
# Check if cache is writable
touch ~/.cache/last-cat-index
echo "0" > ~/.cache/last-cat-index

# Check permissions
ls -l ~/.config/fastfetch/rotating-cat.sh
# Should be: -rwxr-xr-x

chmod +x ~/.config/fastfetch/rotating-cat.sh
```

**ASCII art looks broken**:
```bash
# Check terminal TERM variable
echo $TERM
# Should be: xterm-256color

# Check terminal font supports ASCII art
# Try a different font if characters display incorrectly
```

---

## Script Maintenance

### Permission Check

Run this to ensure all scripts are executable:
```bash
chmod +x ~/.config/waybar/network-status.sh
chmod +x ~/.config/waybar/cat-pet.sh
chmod +x ~/.config/fastfetch/rotating-cat.sh
```

### Debugging

**Test all scripts**:
```bash
# Waybar scripts
~/.config/waybar/network-status.sh
~/.config/waybar/cat-pet.sh

# Fastfetch script
~/.config/fastfetch/rotating-cat.sh
```

**Check JSON output**:
```bash
# Install jq if not available
sudo pacman -S jq

# Validate JSON
~/.config/waybar/network-status.sh | jq .
~/.config/waybar/cat-pet.sh | jq .
```

**Monitor waybar logs**:
```bash
# Kill waybar
killall waybar

# Run in foreground to see errors
waybar 2>&1 | tee ~/waybar-debug.log
```

### Performance

**Check script execution time**:
```bash
time ~/.config/waybar/network-status.sh
# Should be < 1 second

time ~/.config/waybar/cat-pet.sh
# Should be < 0.1 seconds
```

**If network-status is slow**:
- Reduce ping count: `ping -c 1` (already optimized)
- Increase waybar interval: `"interval": 10`
- Disable slow checks (remove bandwidth if using vnstat)

---

## Adding New Scripts

### Template for Waybar JSON Script

```bash
#!/bin/bash
# Script name and purpose
# Author: MoTTY

# Your logic here
value="Some Value"
tooltip="Some Tooltip"
class="some-class"

# Output JSON
echo "{\"text\":\"$value\", \"tooltip\":\"$tooltip\", \"class\":\"$class\"}"
```

### Template for Waybar Config Entry

```json
"custom/my-script": {
    "exec": "~/.config/waybar/my-script.sh",
    "return-type": "json",
    "interval": 5,
    "format": "{}",
    "tooltip": true,
    "on-click": "some-command",
    "on-right-click": "another-command"
}
```

### Template for Waybar CSS Styling

```css
#custom-my-script {
    background: rgba(34, 49, 71, 0.6);
    color: #e8e6e3;
    padding: 0 12px;
    margin: 0 4px;
    border-radius: 8px;
}

#custom-my-script:hover {
    background: #f4b840;
    color: #152031;
}
```

---

**Made by MoTTY** 🐱

*Scripts that bring the Twilight Cat theme to life*

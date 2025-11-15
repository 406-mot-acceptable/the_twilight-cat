# Twilight Cat - "Vending Machine Lofi" Theme

A cohesive Hyprland desktop theme inspired by an animated wallpaper of a black cat sitting at a bus stop at dusk with a glowing vending machine.

**Made by MoTTY**

## Theme Philosophy

This theme was designed "backwards" from the animated wallpaper, extracting colors and aesthetic elements to create a unified desktop experience. The core concept is "black cat with golden eyes" - a darker charcoal background (#1e1e1e) with golden amber accents (#f4b840) that pop like a cat's eyes in the twilight.

### Design Elements
- **Transparency**: Windows use soft transparency (0.75-0.85 opacity) to let the animated cat wallpaper show through
- **Vending Machine Aesthetic**: UI elements feature warm amber glows reminiscent of lit vending machines at night
- **Lofi Grain**: Subtle blur noise (0.02) creates a nostalgic, lofi aesthetic
- **Cat Features**: Rotating ASCII cats, waybar pet animation, "Made by MoTTY" signature

## Color Palette

```bash
# Primary Colors
Deep Navy:       #152031  # Dusk sky, base backgrounds
Dusk Navy:       #223147  # Twilight atmosphere
Charcoal Grey:   #1e1e1e  # Terminal backgrounds (black cat!)
Soft White:      #e8e6e3  # Foreground text

# Accent Colors
Golden Amber:    #f4b840  # Primary accent (cat's eyes, borders, glows)
Twilight Orchid: #da70d6  # Active window titles (neon pink/purple)
Sky Blue:        #246FC2  # Secondary accents
Soft Blue:       #5A74AE  # Tertiary accents
Twilight Purple: #9A7697  # Dusk clouds
Warm Light:      #AF8A7F  # Light spillage effects

# Full Terminal Palette (16 colors)
Black:           #223147
Red:             #ff6b6b
Green:           #5A74AE
Yellow:          #f4b840  # Golden amber
Blue:            #246FC2
Magenta:         #9A7697
Cyan:            #5A74AE
White:           #e8e6e3

Bright Black:    #2a3a52
Bright Red:      #ff8787
Bright Green:    #7a94ce
Bright Yellow:   #ffc840  # Bright golden amber
Bright Blue:     #4691e2
Bright Magenta:  #ba96b7
Bright Cyan:     #7a94ce
Bright White:    #ffffff
```

## Components

### Hyprland
- **Active opacity**: 0.85 (see the cat moving!)
- **Inactive opacity**: 0.78 (readable but transparent)
- **Blur**: 20px size, 3 passes, 0.02 noise for lofi grain
- **Borders**: 2px golden amber (#f4b840)
- **Active window titles**: Twilight orchid (#da70d6)
- **Rounding**: 12px
- **Dim strength**: 0.22

### Waybar
- **Background**: rgba(21, 32, 49, 0.65) with 2px golden amber bottom glow
- **Module styling**: Vending machine display aesthetic
- **Font size**: 14px
- **Network status**: Custom module showing WARP status, Cloudflare ping, router ping, VPN status, bandwidth
- **Cat pet**: Animated cat emoji that cycles through different expressions
- **Workspaces**: Dynamic (only show active workspaces)

### Terminals (Ghostty & Alacritty)
- **Background**: #1e1e1e (darker charcoal - "black cat")
- **Foreground**: #e8e6e3 (soft white)
- **Cursor**: #f4b840 (golden amber - "cat's eyes")
- **Opacity**: 0.75
- **Blur**: 20px
- **Font**: monospace, size 12
- **Window**: 100 columns x 30 lines
- **Padding**: 8x8
- **Scrollback**: 10000 lines
- **Cursor style**: Underline with blinking

### Fastfetch
- **Rotating cat ASCII**: 8 different cat designs that rotate on each terminal open
- **Alias**: `catfetch` - displays rotating cat + system info
- **Signature**: "Made by MoTTY" appears in rotation

### Wofi (Application Launcher)
- **Vending machine interface**: Amber glow border with twilight background
- **Selection**: Linear gradient from golden amber to warm light
- **Border**: 3px golden amber with soft glow shadow

### Mako (Notifications)
- **Receipt printer aesthetic**: Minimal design with amber accents
- **Background**: rgba(21, 32, 49, 0.92)
- **Border**: 2px golden amber

### Swaylock (Screen Lock)
- **After-dark vending machine**: Golden amber ring on dark background
- **Ring color**: #f4b840
- **Inside color**: #152031

### Wlogout (Power Menu)
- **Power button interface**: Amber glow effects on hover
- **Background**: rgba(21, 32, 49, 0.90)

## File Structure

```
~/.config/
├── hypr/
│   ├── hyprland.conf              # Main Hyprland config
│   └── config/
│       ├── colors.conf            # Color palette definitions
│       ├── decorations.conf       # Window decorations, blur, opacity
│       ├── variables.conf         # Border colors, gaps
│       ├── keybinds.conf          # Keyboard shortcuts
│       ├── defaults.conf          # Default apps (terminal: ghostty)
│       ├── animations.conf        # Animation settings
│       ├── autostart.conf         # Startup applications
│       ├── environment.conf       # Environment variables
│       ├── input.conf             # Input device configuration
│       ├── monitor.conf           # Monitor configuration
│       └── windowrules.conf       # Window rules
├── waybar/
│   ├── config                     # Waybar modules and layout
│   ├── style.css                  # Waybar styling
│   ├── network-status.sh          # Network monitoring script
│   └── cat-pet.sh                 # Animated cat emoji script
├── ghostty/
│   └── config                     # Ghostty terminal config
├── alacritty/
│   └── alacritty.toml             # Alacritty terminal config
├── fastfetch/
│   ├── config.jsonc               # Fastfetch configuration
│   └── rotating-cat.sh            # Rotating cat ASCII script
├── wofi/
│   ├── config                     # Wofi launcher config
│   └── style.css                  # Vending machine styling
├── mako/
│   └── config                     # Notification daemon config
├── swaylock/
│   └── config                     # Screen lock config
└── wlogout/
    ├── layout                     # Power menu layout
    └── style.css                  # Power menu styling
```

## Installation

### Prerequisites
```bash
# Core components
sudo pacman -S hyprland waybar ghostty alacritty fastfetch wofi mako swaylock wlogout

# Additional tools
sudo pacman -S mpvpaper grimblast brightnessctl playerctl pamixer
```

### Setup

1. **Backup existing configs** (if you have them):
```bash
mkdir -p ~/.config-backup
cp -r ~/.config/hypr ~/.config-backup/
cp -r ~/.config/waybar ~/.config-backup/
# ... backup other configs as needed
```

2. **Clone this repository**:
```bash
git clone <repo-url> ~/twilight-cat-theme
cd ~/twilight-cat-theme
```

3. **Copy configuration files**:
```bash
# Copy all config directories
cp -r hypr ~/.config/
cp -r waybar ~/.config/
cp -r ghostty ~/.config/
cp -r alacritty ~/.config/
cp -r fastfetch ~/.config/
cp -r wofi ~/.config/
cp -r mako ~/.config/
cp -r swaylock ~/.config/
cp -r wlogout ~/.config/
```

4. **Make scripts executable**:
```bash
chmod +x ~/.config/waybar/network-status.sh
chmod +x ~/.config/waybar/cat-pet.sh
chmod +x ~/.config/fastfetch/rotating-cat.sh
```

5. **Set up wallpaper** (optional):
```bash
# Place your animated wallpaper video
cp /path/to/black-cat-bus-stop-at-dusk-moewalls-com.mp4 ~/Pictures/

# Start mpvpaper (or add to autostart)
mpvpaper -o "no-audio loop" eDP-1 ~/Pictures/black-cat-bus-stop-at-dusk-moewalls-com.mp4
```

6. **Add catfetch alias to ~/.zshrc**:
```bash
echo "alias catfetch='~/.config/fastfetch/rotating-cat.sh && fastfetch --logo none'" >> ~/.zshrc
source ~/.zshrc
```

7. **Reload Hyprland**:
```bash
hyprctl reload
```

## Key Bindings

- `SUPER + T` - Open terminal (Ghostty)
- `SUPER + A` - Application launcher (Wofi)
- `SUPER + E` - File manager (Nemo)
- `SUPER + B` - Browser (Firefox)
- `SUPER + L` - Lock screen
- `SUPER + O` - Reload Waybar
- `SUPER + SHIFT + S` - Screenshot area

## Customization

### Adjust Terminal Opacity
Edit `~/.config/ghostty/config` or `~/.config/alacritty/alacritty.toml`:
```bash
# More transparent
background-opacity = 0.65

# Less transparent
background-opacity = 0.85
```

### Adjust Window Opacity
Edit `~/.config/hypr/config/decorations.conf`:
```bash
active_opacity = 0.85    # Active windows
inactive_opacity = 0.78  # Inactive windows
```

### Change Border Colors
Edit `~/.config/hypr/config/variables.conf`:
```bash
col.active_border = $vendingamber    # Golden amber
col.inactive_border = $dusknavy      # Dusk navy
```

### Modify Color Palette
Edit `~/.config/hypr/config/colors.conf` to change the base colors, then update terminal configs to match.

## Features

### Network Status Module
Shows real-time information:
- WARP VPN status (Connected/Disconnected)
- Cloudflare ping (1.1.1.1)
- Router ping (192.168.101.1)
- Work VPN status
- Download/upload bandwidth

### Rotating Cat ASCII
8 different cat ASCII arts that rotate each time you open a terminal:
- Classic sitting cat
- Sleeping cat with "ZZZzz"
- Waving cat
- Round cat
- Cat with big eyes
- ᓚᘏᗢ with "Made by MoTTY"
- Lying cat
- Cute minimalist cat

Use `catfetch` command to see a new cat with your system info!

### Waybar Cat Pet
Animated cat emoji in the waybar that changes expressions every 3 seconds. Hover over it to see it grow!

## Technical Details

### Transparency Implementation
The theme uses layered transparency to create depth:
1. **Waybar**: 0.65 opacity - most transparent to show wallpaper
2. **Terminals**: 0.75 opacity - readable but shows animation
3. **Active windows**: 0.85 opacity - clear focus
4. **Inactive windows**: 0.78 opacity - dimmed but readable

### Blur Configuration
Hyprland blur settings create the lofi aesthetic:
- **Size**: 20px for soft, dreamy blur
- **Passes**: 3 for smooth blend with wallpaper
- **Noise**: 0.02 for subtle grain texture
- **Vibrancy**: 0.2 for enhanced color depth
- **Xray**: true for better layering

## Troubleshooting

### Waybar not loading
```bash
killall waybar
waybar &
```

### Colors not applying in terminal
Make sure you're using Ghostty or Alacritty. Check terminal config files match the theme.

### Blur too intense / not enough
Edit `~/.config/hypr/config/decorations.conf`:
```bash
blur {
    size = 15     # Reduce for less blur
    passes = 2    # Reduce for performance
}
```

### Cat ASCII not rotating
Check script permissions:
```bash
chmod +x ~/.config/fastfetch/rotating-cat.sh
```

Verify cache directory:
```bash
ls -la ~/.cache/last-cat-index
```

## Credits

**Made by MoTTY**

Inspired by:
- Animated wallpaper: "Black Cat at Bus Stop at Dusk" (moewalls.com)
- Tokyo Night color scheme
- Vending machine lofi aesthetic
- ASCII art from asciiart.eu and user.xmission.com

## License

MIT License - Feel free to use, modify, and share!

## Screenshots

(Add screenshots here after setup)

- Full desktop with transparent windows showing cat animation
- Terminal with rotating cat ASCII
- Wofi launcher with vending machine aesthetic
- Waybar with cat pet animation
- Lock screen with golden amber ring

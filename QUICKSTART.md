# Quick Start Guide - Twilight Cat Theme

Get up and running with the Twilight Cat theme in minutes!

## Prerequisites Check

Run these commands to check if you have the required components:

```bash
# Check installed packages
pacman -Q hyprland waybar ghostty alacritty fastfetch wofi mako swaylock wlogout mpvpaper 2>/dev/null

# If any are missing, install them:
sudo pacman -S hyprland waybar ghostty alacritty fastfetch wofi mako swaylock wlogout mpvpaper grimblast brightnessctl playerctl
```

## 5-Minute Setup

### 1. Backup Your Current Configs (IMPORTANT!)

```bash
# Create backup directory
mkdir -p ~/.config-backup-$(date +%Y%m%d)

# Backup existing configs
for dir in hypr waybar ghostty alacritty fastfetch wofi mako swaylock wlogout; do
    if [ -d ~/.config/$dir ]; then
        cp -r ~/.config/$dir ~/.config-backup-$(date +%Y%m%d)/
        echo "Backed up $dir"
    fi
done
```

### 2. Clone and Copy Configs

```bash
# Clone the repository
cd ~
git clone <YOUR-REPO-URL> twilight-cat-theme
cd twilight-cat-theme

# Copy all configuration files
cp -r config/* ~/.config/

# Or copy selectively if you only want specific components:
# cp -r config/hypr ~/.config/
# cp -r config/waybar ~/.config/
# etc.
```

### 3. Make Scripts Executable

```bash
chmod +x ~/.config/waybar/network-status.sh
chmod +x ~/.config/waybar/cat-pet.sh
chmod +x ~/.config/fastfetch/rotating-cat.sh
```

### 4. Add Catfetch Alias

```bash
# For Zsh users:
echo 'alias catfetch="~/.config/fastfetch/rotating-cat.sh && fastfetch --logo none"' >> ~/.zshrc
source ~/.zshrc

# For Bash users:
echo 'alias catfetch="~/.config/fastfetch/rotating-cat.sh && fastfetch --logo none"' >> ~/.bashrc
source ~/.bashrc
```

### 5. Set Up Wallpaper (Optional)

```bash
# Copy your animated wallpaper to Pictures
cp /path/to/black-cat-bus-stop-at-dusk-moewalls-com.mp4 ~/Pictures/

# Test mpvpaper (replace eDP-1 with your monitor name from 'hyprctl monitors')
mpvpaper -o "no-audio loop" eDP-1 ~/Pictures/black-cat-bus-stop-at-dusk-moewalls-com.mp4

# To find your monitor name:
hyprctl monitors | grep "Monitor"
```

### 6. Reload Hyprland

```bash
# Option 1: Reload configuration
hyprctl reload

# Option 2: Restart Hyprland
# Log out and log back in

# Option 3: Reload just Waybar
killall waybar && waybar &
```

### 7. Test Everything!

```bash
# Test terminal
ghostty

# In the new terminal, test catfetch
catfetch

# Test app launcher
# Press SUPER + A

# Test network status
# Check waybar for network info

# Test cat pet
# Look at waybar, you should see an animated cat emoji
```

## Troubleshooting

### Waybar Not Loading
```bash
# Kill and restart
killall waybar
waybar &

# Check for errors
waybar 2>&1 | head -20
```

### Network Status Not Showing
```bash
# Check script permissions
ls -l ~/.config/waybar/network-status.sh

# Test script manually
~/.config/waybar/network-status.sh

# Check if required tools are installed
which warp-cli curl ping
```

### Ghostty Not Opening
```bash
# Check if ghostty is installed
which ghostty

# Test ghostty directly
ghostty

# Check Hyprland default terminal setting
grep terminal ~/.config/hypr/config/defaults.conf
```

### Cat ASCII Not Rotating
```bash
# Check script permissions
chmod +x ~/.config/fastfetch/rotating-cat.sh

# Test script directly
~/.config/fastfetch/rotating-cat.sh

# Check cache file
ls -la ~/.cache/last-cat-index
```

### Colors Look Wrong
```bash
# Verify TERM environment variable
echo $TERM
# Should be: xterm-256color

# Check terminal config files exist
ls -l ~/.config/ghostty/config
ls -l ~/.config/alacritty/alacritty.toml

# Restart terminal
```

### Transparency Not Working
```bash
# Check if compositor is running
pgrep -a Hyprland

# Verify decoration settings
cat ~/.config/hypr/config/decorations.conf | grep opacity

# Check if Xray blur is enabled
cat ~/.config/hypr/config/decorations.conf | grep xray
```

## Customization Quick Tips

### Adjust Transparency Levels

**Edit**: `~/.config/hypr/config/decorations.conf`

```bash
# More transparent (see more wallpaper)
active_opacity = 0.75
inactive_opacity = 0.65

# Less transparent (more readable)
active_opacity = 0.90
inactive_opacity = 0.85
```

### Change Border Colors

**Edit**: `~/.config/hypr/config/variables.conf`

```bash
# Active window border
col.active_border = $vendingamber    # Golden amber

# Try different colors:
# col.active_border = $skyblue       # Sky blue
# col.active_border = $twilightpurple  # Twilight purple
```

### Adjust Blur Intensity

**Edit**: `~/.config/hypr/config/decorations.conf`

```bash
blur {
    size = 15     # Less blur (default: 20)
    passes = 2    # Faster (default: 3)
    noise = 0.01  # Less grain (default: 0.02)
}
```

### Disable Cat Pet Animation

**Edit**: `~/.config/waybar/config`

Remove or comment out the cat-pet module:
```json
"modules-right": [
    // "custom/cat-pet",  // <-- Commented out
    "custom/network-status",
    // ... rest of modules
]
```

### Change Terminal Font Size

**Ghostty**: Edit `~/.config/ghostty/config`
```bash
font-size = 14  # Larger (default: 12)
```

**Alacritty**: Edit `~/.config/alacritty/alacritty.toml`
```toml
[font]
size = 14  # Larger (default: 12)
```

## Key Bindings Reference

Quick reference for the most common shortcuts:

| Key Binding | Action |
|------------|--------|
| `SUPER + T` | Open terminal (Ghostty) |
| `SUPER + A` | Application launcher (Wofi) |
| `SUPER + E` | File manager |
| `SUPER + B` | Browser |
| `SUPER + Q` | Close window |
| `SUPER + V` | Toggle floating |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + L` | Lock screen |
| `SUPER + O` | Reload Waybar |
| `SUPER + 1-9` | Switch workspace |
| `SUPER + SHIFT + S` | Screenshot area |
| `SUPER + G` | Remove gaps |
| `SUPER + SHIFT + G` | Reset gaps |

## What's Next?

1. **Take Screenshots**: Capture your new setup and add to the repo
2. **Customize Colors**: Tweak the color palette to your preference
3. **Add Wallpaper**: Set up the animated cat wallpaper
4. **Explore Features**: Try all the cat-themed features
5. **Share**: Post your setup on r/unixporn or other communities!

## Need More Help?

- Full documentation: See `README.md`
- Component details: See `COMPONENTS.md`
- Color reference: See `COLORS.md`

**Made by MoTTY** 🐱

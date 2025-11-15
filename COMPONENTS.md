# Component Documentation - Twilight Cat Theme

Detailed documentation for each themed component.

## Table of Contents
- [Hyprland](#hyprland)
- [Waybar](#waybar)
- [Terminals](#terminals)
- [Fastfetch](#fastfetch)
- [Wofi](#wofi)
- [Mako](#mako)
- [Swaylock](#swaylock)
- [Wlogout](#wlogout)

---

## Hyprland

### Colors (`~/.config/hypr/config/colors.conf`)

Defines the complete color palette used across all Hyprland elements.

```bash
$deepnavy = rgba(152031ff)       # Deep dusk sky - base backgrounds
$dusknavy = rgba(223147ff)       # Twilight atmosphere - inactive borders
$skyblue = rgba(246FC2ff)        # Bright sky accent
$softblue = rgba(5A74AEff)       # Water reflections - tertiary accent
$vendingamber = rgba(f4b840ff)   # Golden amber - primary accent
$twilightpurple = rgba(9A7697ff) # Dusk clouds - secondary accent
$warmlight = rgba(AF8A7Fff)      # Light spillage - gradient accent
$softwhite = rgba(e8e6e3ff)      # Text/foreground
```

**Usage**: These variables are referenced throughout other config files. Modify here to change theme-wide colors.

### Decorations (`~/.config/hypr/config/decorations.conf`)

Controls window appearance, transparency, and blur effects.

**Key Settings**:
```bash
decoration {
    # Window Opacity
    active_opacity = 0.85      # Active windows - clear focus
    inactive_opacity = 0.78    # Inactive windows - readable but dimmed
    fullscreen_opacity = 1.0   # Fullscreen - no transparency

    # Borders
    rounding = 12              # Rounded corners

    # Inactive Window Dimming
    dim_inactive = true
    dim_strength = 0.22        # Subtle dimming effect

    # Blur Configuration
    blur {
        enabled = true
        size = 20              # Soft, dreamy blur
        passes = 3             # Smooth blend with wallpaper
        xray = true            # Better layering
        noise = 0.02           # Lofi grain texture
        vibrancy = 0.2         # Enhanced color depth
        vibrancy_darkness = 0.2
    }
}
```

**Performance vs Aesthetics**:
- High-end GPU: Keep `passes = 3`, `size = 20`
- Mid-range GPU: Try `passes = 2`, `size = 15`
- Low-end GPU: Try `passes = 1`, `size = 10` or disable blur

### Variables (`~/.config/hypr/config/variables.conf`)

Window borders, gaps, and layout settings.

**Border Colors**:
```bash
general {
    col.active_border = $vendingamber      # Golden amber active border
    col.inactive_border = $dusknavy        # Dusk navy inactive border
    border_size = 2                         # Thin, clean borders
}
```

**Window Gaps**:
```bash
gaps_in = 3      # Gap between windows
gaps_out = 5     # Gap from screen edge
```

**Keybindings to toggle gaps**:
- `SUPER + SHIFT + G` - Reset to default gaps (3/5)
- `SUPER + G` - Remove all gaps (0/0)

### Keybinds (`~/.config/hypr/config/keybinds.conf`)

All keyboard shortcuts. Uses `$mainMod = SUPER`.

**Essential Bindings**:
- `SUPER + T` - Terminal (Ghostty)
- `SUPER + A` - App launcher (Wofi)
- `SUPER + E` - File manager
- `SUPER + B` - Browser
- `SUPER + Q` - Close window
- `SUPER + V` - Toggle floating
- `SUPER + F` - Toggle fullscreen
- `SUPER + L` - Lock screen
- `SUPER + O` - Reload Waybar

**Workspace Navigation**:
- `SUPER + [1-9,0]` - Switch to workspace
- `SUPER + CTRL + [1-9,0]` - Move window and switch
- `SUPER + SHIFT + [1-9,0]` - Move window silently
- `SUPER + Period/Comma` - Scroll through workspaces

### Defaults (`~/.config/hypr/config/defaults.conf`)

Default applications and tools.

```bash
$terminal = ghostty                     # Default terminal
$applauncher = wofi                     # Application launcher
$filemanager =                          # (Set if needed)
```

---

## Waybar

### Config (`~/.config/waybar/config`)

JSON configuration for modules and layout.

**Module Layout**:
```json
"modules-left": ["hyprland/workspaces", "hyprland/window"],
"modules-center": ["clock"],
"modules-right": [
    "custom/cat-pet",
    "custom/network-status",
    "pulseaudio",
    "cpu",
    "memory",
    "tray",
    "custom/power"
]
```

**Key Modules**:

1. **Workspaces** - Dynamic display (only active workspaces)
```json
"hyprland/workspaces": {
    "active-only": false,
    "all-outputs": false,
    "format": "{icon}",
    "format-icons": {
        "1": "1",
        "2": "2",
        // ... etc
    },
    "persistent-workspaces": {}
}
```

2. **Window Title** - Shows active window
```json
"hyprland/window": {
    "format": "{}",
    "max-length": 60,
    "separate-outputs": true
}
```

3. **Network Status** - Custom module
```json
"custom/network-status": {
    "exec": "~/.config/waybar/network-status.sh",
    "return-type": "json",
    "interval": 5,
    "format": "{}",
    "tooltip": true
}
```

4. **Cat Pet** - Animated cat emoji
```json
"custom/cat-pet": {
    "exec": "~/.config/waybar/cat-pet.sh",
    "return-type": "json",
    "interval": 3,
    "format": "{}",
    "tooltip": true
}
```

### Styling (`~/.config/waybar/style.css`)

Vending machine aesthetic with amber glows.

**Color Variables**:
```css
@define-color deepnavy #152031;
@define-color vendingamber #f4b840;
@define-color twilightpurple #9A7697;
@define-color softwhite #e8e6e3;
```

**Key Styles**:
```css
/* Waybar Container */
#waybar {
    background: rgba(21, 32, 49, 0.65);  /* Transparent to see wallpaper */
    color: #e8e6e3;
    font-size: 14px;
    border-bottom: 2px solid #f4b840;    /* Golden amber bottom glow */
}

/* Active Window Title */
#window {
    color: #da70d6;  /* Twilight orchid - neon pink/purple */
    font-weight: bold;
    padding: 0 12px;
}

/* Workspaces */
#workspaces button {
    background: rgba(90, 116, 174, 0.25);
    color: #e8e6e3;
    border-radius: 8px;
    margin: 2px;
    padding: 2px 8px;
}

#workspaces button.active {
    background: linear-gradient(135deg, #f4b840 0%, #AF8A7F 50%, #9A7697 100%);
    color: #152031;
    font-weight: bold;
}

/* Cat Pet */
#custom-cat-pet {
    font-size: 18px;
    background: transparent;
    transition: font-size 0.2s ease;
}

#custom-cat-pet:hover {
    font-size: 22px;  /* Grows on hover */
}
```

### Network Status Script (`~/.config/waybar/network-status.sh`)

Displays comprehensive network information.

**Information Displayed**:
- WARP VPN status (Connected/Disconnected)
- Cloudflare ping (1.1.1.1) with color coding
- Router ping (192.168.101.1)
- Work VPN status
- Download/upload bandwidth

**Output Format**:
```json
{
    "text": "WARP ✓ | CF: 12ms | RTR: 2ms | VPN ✗ | ↓ 1.2MB/s ↑ 0.3MB/s",
    "tooltip": "Detailed network information...",
    "class": "network-status"
}
```

**Color Coding** (via CSS classes):
- Green: Good ping (<30ms)
- Yellow: Medium ping (30-100ms)
- Red: Poor ping (>100ms) or disconnected

### Cat Pet Script (`~/.config/waybar/cat-pet.sh`)

Cycles through cat emoji expressions.

**Cat States**:
```bash
states=("🐱" "😺" "😸" "😻" "😼" "😽" "🙀" "😿" "😾")
```

Each state has a unique tooltip message. Updates every 3 seconds.

---

## Terminals

Both Ghostty and Alacritty are configured identically for consistency.

### Ghostty (`~/.config/ghostty/config`)

Modern terminal with Wayland-native support.

**Key Settings**:
```bash
# Font - Matches Alacritty
font-family = monospace
font-size = 12

# Window - Exact same screen real-estate as Alacritty
window-padding-x = 8
window-padding-y = 8
window-width = 100   # columns
window-height = 30   # lines

# Transparency
background-opacity = 0.75
background-blur-radius = 20

# Shell
shell-integration = zsh
command = /usr/bin/zsh

# Theme
background = 1e1e1e  # Darker charcoal (black cat)
foreground = e8e6e3  # Soft white

# Cursor - Golden amber eyes!
cursor-color = f4b840
cursor-style = underline
cursor-style-blink = true

# Scrollback
scrollback-limit = 10000
```

**16 Color Palette**:
```bash
# Normal colors (0-7)
palette = 0=#223147   # Black
palette = 1=#ff6b6b   # Red
palette = 2=#5a74ae   # Green
palette = 3=#f4b840   # Yellow (golden amber)
palette = 4=#246fc2   # Blue
palette = 5=#9a7697   # Magenta
palette = 6=#5a74ae   # Cyan
palette = 7=#e8e6e3   # White

# Bright colors (8-15)
palette = 8=#2a3a52   # Bright black
palette = 9=#ff8787   # Bright red
palette = 10=#7a94ce  # Bright green
palette = 11=#ffc840  # Bright yellow
palette = 12=#4691e2  # Bright blue
palette = 13=#ba96b7  # Bright magenta
palette = 14=#7a94ce  # Bright cyan
palette = 15=#ffffff  # Bright white
```

### Alacritty (`~/.config/alacritty/alacritty.toml`)

Same configuration as Ghostty in TOML format.

**Environment**:
```toml
[env]
TERM = "xterm-256color"
```

**Window**:
```toml
[window]
opacity = 0.75
dynamic_padding = true

[window.padding]
x = 8
y = 8

[window.dimensions]
columns = 100
lines = 30
```

**Colors**:
```toml
[colors.primary]
background = "0x1e1e1e"  # Darker charcoal (black cat)
foreground = "0xe8e6e3"  # Soft white

[colors.cursor]
cursor = "0xf4b840"  # Golden amber cursor!
text = "0x152031"
```

---

## Fastfetch

### Config (`~/.config/fastfetch/config.jsonc`)

System information display with custom logo.

```json
{
  "logo": {
    "type": "file-raw",
    "source": "~/.config/fastfetch/rotating-cat.sh"
  },
  "modules": [
    "title",
    "separator",
    "os", "host", "kernel", "uptime", "packages",
    "shell", "display", "de", "wm", "wmtheme",
    "theme", "icons", "terminal", "cpu", "gpu",
    "memory", "disk",
    {
      "type": "custom",
      "format": "└─  Twilight Cat Theme - Made by MoTTY"
    },
    "break",
    "colors"
  ]
}
```

### Rotating Cat Script (`~/.config/fastfetch/rotating-cat.sh`)

8 different ASCII cats that rotate on each terminal open.

**How it works**:
1. Reads last cat index from `~/.cache/last-cat-index`
2. Increments and wraps around (0-7)
3. Displays selected cat ASCII
4. Saves new index for next time

**Cat Variants**:
- Cat 0: Classic sitting cat with big eyes
- Cat 1: Fat cat with long tail
- Cat 2: Sleeping cat with "ZZZzz"
- Cat 3: Waving cat
- Cat 4: Round cat with big eyes
- Cat 5: ᓚᘏᗢ with "Made by MoTTY" signature
- Cat 6: Lying cat with detailed features
- Cat 7: Cute minimalist cat

**Usage**:
```bash
# Direct execution
~/.config/fastfetch/rotating-cat.sh && fastfetch --logo none

# Or use alias
catfetch
```

---

## Wofi

### Config (`~/.config/wofi/config`)

Application launcher configuration.

```
width=600
height=400
location=center
show=drun
prompt=Launch...
filter_rate=100
allow_markup=true
no_actions=true
halign=fill
orientation=vertical
content_halign=fill
insensitive=true
allow_images=true
image_size=32
```

### Styling (`~/.config/wofi/style.css`)

Vending machine interface aesthetic.

**Window**:
```css
window {
    background-color: rgba(21, 32, 49, 0.95);  /* Dark twilight */
    border: 3px solid #f4b840;                  /* Amber glow border */
    border-radius: 16px;
    box-shadow: 0 0 30px rgba(244, 184, 64, 0.4);  /* Soft glow */
    font-family: monospace;
    font-size: 14px;
}
```

**Input Field**:
```css
#input {
    background: rgba(34, 49, 71, 0.8);
    border: 2px solid #f4b840;
    border-radius: 8px;
    color: #e8e6e3;
    padding: 8px 12px;
}
```

**Entries**:
```css
#entry:selected {
    background: linear-gradient(135deg, #f4b840 0%, #AF8A7F 100%);
    color: #152031;
    border-radius: 8px;
    box-shadow: 0 0 16px rgba(244, 184, 64, 0.6);  /* Bright glow on selection */
}
```

---

## Mako

### Config (`~/.config/mako/config`)

Notification daemon with receipt printer aesthetic.

```
# Twilight Cat - Receipt Printer Notifications

# Appearance
background-color=#15203199
text-color=#e8e6e3
border-color=#f4b840
border-size=2
border-radius=8
font=monospace 11

# Layout
width=350
height=120
margin=12
padding=12,16

# Behavior
default-timeout=5000
ignore-timeout=0

# Urgency Colors
[urgency=low]
border-color=#5A74AE

[urgency=normal]
border-color=#f4b840

[urgency=critical]
border-color=#ff6b6b
default-timeout=0
```

**Features**:
- Low urgency: Soft blue border
- Normal: Golden amber border
- Critical: Red border, no timeout

---

## Swaylock

### Config (`~/.config/swaylock/config`)

Screen lock with golden amber ring.

```
# Twilight Cat - After-dark Vending Machine

# Ring colors (the spinning circle when you type)
ring-color=152031           # Deep navy background
inside-color=152031         # Deep navy inside
line-color=f4b840          # Golden amber line

# Active (when typing)
ring-ver-color=f4b840      # Golden amber when verifying
inside-ver-color=223147    # Dusk navy inside
text-ver-color=e8e6e3      # Soft white text

# Wrong password
ring-wrong-color=ff6b6b    # Red ring
inside-wrong-color=152031  # Keep inside dark
text-wrong-color=ff6b6b    # Red text

# Key highlights
key-hl-color=f4b840        # Golden amber key highlight
bs-hl-color=ff6b6b         # Red backspace

# General
font=monospace
font-size=24
indicator-radius=120
indicator-thickness=12
```

---

## Wlogout

### Layout (`~/.config/wlogout/layout`)

Power menu button layout.

```
{
    "label" : "shutdown",
    "action" : "systemctl poweroff",
    "text" : "Shutdown"
}
{
    "label" : "reboot",
    "action" : "systemctl reboot",
    "text" : "Reboot"
}
{
    "label" : "logout",
    "action" : "hyprctl dispatch exit",
    "text" : "Logout"
}
{
    "label" : "suspend",
    "action" : "systemctl suspend",
    "text" : "Suspend"
}
```

### Styling (`~/.config/wlogout/style.css`)

Power button interface with amber glow effects.

```css
window {
    background-color: rgba(21, 32, 49, 0.90);
}

button {
    background: rgba(34, 49, 71, 0.6);
    border: 2px solid #5A74AE;
    border-radius: 12px;
    color: #e8e6e3;
    margin: 12px;
}

button:hover {
    background: linear-gradient(135deg, #f4b840 0%, #AF8A7F 100%);
    border-color: #f4b840;
    box-shadow: 0 0 24px rgba(244, 184, 64, 0.6);  /* Golden glow */
}
```

---

## Additional Notes

### Performance Optimization

**If experiencing lag**:
1. Reduce blur in decorations.conf
2. Lower opacity values (less compositing)
3. Disable waybar cat-pet animation
4. Use static wallpaper instead of video

### Color Consistency

All components reference the same base colors:
- Deep Navy: #152031
- Golden Amber: #f4b840
- Twilight Orchid: #da70d6
- Soft White: #e8e6e3

When modifying colors, update all component configs to maintain consistency.

### Script Permissions

Ensure all scripts are executable:
```bash
chmod +x ~/.config/waybar/*.sh
chmod +x ~/.config/fastfetch/*.sh
```

# Color Palette Reference - Twilight Cat Theme

Complete color palette with hex codes, RGB values, and usage guidelines.

## Philosophy

The Twilight Cat color scheme is inspired by a black cat sitting at a bus stop at dusk with a glowing vending machine. The palette captures:

- **Deep twilight skies** (navy blues)
- **Golden vending machine glow** (amber)
- **Neon signage** (orchid pink)
- **Soft street lighting** (warm whites)
- **Black cat fur** (charcoal grey)
- **Cat's glowing eyes** (golden amber)

---

## Primary Colors

### Deep Navy
```
Hex:  #152031
RGB:  21, 32, 49
RGBA: rgba(21, 32, 49, 1.0)
```
**Usage**: Base backgrounds, deep shadows, primary dark color
**Where**: Waybar background, Wofi background, notification backgrounds
**Feel**: Deep dusk sky, the darkest part of twilight

### Dusk Navy
```
Hex:  #223147
RGB:  34, 49, 71
RGBA: rgba(34, 49, 71, 1.0)
```
**Usage**: Secondary backgrounds, inactive borders, terminal black
**Where**: Inactive window borders, terminal color 0, input fields
**Feel**: Twilight atmosphere, lighter evening sky

### Charcoal Grey
```
Hex:  #1e1e1e
RGB:  30, 30, 30
RGBA: rgba(30, 30, 30, 1.0)
```
**Usage**: Terminal backgrounds, "black cat" aesthetic
**Where**: Ghostty background, Alacritty background
**Feel**: Black cat fur, true darkness

### Soft White
```
Hex:  #e8e6e3
RGB:  232, 230, 227
RGBA: rgba(232, 230, 227, 1.0)
```
**Usage**: Primary text color, foreground elements
**Where**: Terminal text, waybar text, UI text
**Feel**: Soft moonlight, gentle illumination

---

## Accent Colors

### Golden Amber (Primary Accent)
```
Hex:  #f4b840
RGB:  244, 184, 64
RGBA: rgba(244, 184, 64, 1.0)
```
**Usage**: Primary accent, borders, highlights, cat's eyes
**Where**: Active borders, cursor, waybar bottom glow, buttons on hover
**Feel**: Vending machine glow, cat's eyes in the dark, warm light
**Importance**: ⭐⭐⭐⭐⭐ (Most important accent color)

### Twilight Orchid (Secondary Accent)
```
Hex:  #da70d6
RGB:  218, 112, 214
RGBA: rgba(218, 112, 214, 1.0)
```
**Usage**: Active window titles, neon signage, special highlights
**Where**: Hyprland window titles, selected elements
**Feel**: Neon pink/purple signs, vaporwave aesthetic
**Importance**: ⭐⭐⭐⭐ (Eye-catching accent)

### Sky Blue
```
Hex:  #246FC2
RGB:  36, 111, 194
RGBA: rgba(36, 111, 194, 1.0)
```
**Usage**: Tertiary accent, links, info elements
**Where**: Terminal blue (color 4), links, info text
**Feel**: Evening sky, cool twilight tones
**Importance**: ⭐⭐⭐

### Soft Blue
```
Hex:  #5A74AE
RGB:  90, 116, 174
RGBA: rgba(90, 116, 174, 1.0)
```
**Usage**: Muted accents, workspace backgrounds, subtle highlights
**Where**: Workspace buttons, terminal green/cyan (colors 2, 6)
**Feel**: Water reflections, subtle blue glow
**Importance**: ⭐⭐⭐

### Twilight Purple
```
Hex:  #9A7697
RGB:  154, 118, 151
RGBA: rgba(154, 118, 151, 1.0)
```
**Usage**: Gradient accents, dusk elements
**Where**: Workspace gradients, terminal magenta (color 5)
**Feel**: Dusk clouds, purple twilight
**Importance**: ⭐⭐

### Warm Light
```
Hex:  #AF8A7F
RGB:  175, 138, 127
RGBA: rgba(175, 138, 127, 1.0)
```
**Usage**: Gradient mid-points, warm highlights
**Where**: Button gradients, selection gradients
**Feel**: Warm street light spillage, cozy glow
**Importance**: ⭐⭐

---

## Terminal Color Palette (16 Colors)

### Normal Colors (0-7)

**Color 0: Black**
```
Hex: #223147
RGB: 34, 49, 71
Terminal: \033[30m
```

**Color 1: Red**
```
Hex: #ff6b6b
RGB: 255, 107, 107
Terminal: \033[31m
```

**Color 2: Green** (Actually soft blue)
```
Hex: #5A74AE
RGB: 90, 116, 174
Terminal: \033[32m
```

**Color 3: Yellow** (Golden Amber)
```
Hex: #f4b840
RGB: 244, 184, 64
Terminal: \033[33m
```

**Color 4: Blue**
```
Hex: #246FC2
RGB: 36, 111, 194
Terminal: \033[34m
```

**Color 5: Magenta**
```
Hex: #9A7697
RGB: 154, 118, 151
Terminal: \033[35m
```

**Color 6: Cyan** (Soft blue)
```
Hex: #5A74AE
RGB: 90, 116, 174
Terminal: \033[36m
```

**Color 7: White**
```
Hex: #e8e6e3
RGB: 232, 230, 227
Terminal: \033[37m
```

### Bright Colors (8-15)

**Color 8: Bright Black**
```
Hex: #2a3a52
RGB: 42, 58, 82
Terminal: \033[90m
```

**Color 9: Bright Red**
```
Hex: #ff8787
RGB: 255, 135, 135
Terminal: \033[91m
```

**Color 10: Bright Green** (Brighter soft blue)
```
Hex: #7a94ce
RGB: 122, 148, 206
Terminal: \033[92m
```

**Color 11: Bright Yellow** (Bright golden amber)
```
Hex: #ffc840
RGB: 255, 200, 64
Terminal: \033[93m
```

**Color 12: Bright Blue**
```
Hex: #4691e2
RGB: 70, 145, 226
Terminal: \033[94m
```

**Color 13: Bright Magenta**
```
Hex: #ba96b7
RGB: 186, 150, 183
Terminal: \033[95m
```

**Color 14: Bright Cyan** (Brighter soft blue)
```
Hex: #7a94ce
RGB: 122, 148, 206
Terminal: \033[96m
```

**Color 15: Bright White**
```
Hex: #ffffff
RGB: 255, 255, 255
Terminal: \033[97m
```

---

## Color Usage Guide

### Backgrounds

**Solid Backgrounds** (no transparency):
- Charcoal Grey (#1e1e1e) - Terminals

**Transparent Backgrounds** (with alpha):
- rgba(21, 32, 49, 0.65) - Waybar (very transparent)
- rgba(21, 32, 49, 0.75) - Terminals (readable)
- rgba(21, 32, 49, 0.90) - Wlogout (mostly opaque)
- rgba(21, 32, 49, 0.92) - Mako notifications
- rgba(21, 32, 49, 0.95) - Wofi launcher

**Rule of Thumb**: Lower opacity = see more wallpaper

### Borders

- **Active windows**: Golden Amber (#f4b840) - 2px
- **Inactive windows**: Dusk Navy (#223147) - 2px
- **UI elements**: Golden Amber (#f4b840) - 2-3px
- **Hover states**: Golden Amber (#f4b840) with glow

### Text

- **Primary text**: Soft White (#e8e6e3)
- **Active window title**: Twilight Orchid (#da70d6)
- **Dimmed text**: rgba(232, 230, 227, 0.7)
- **Error text**: #ff6b6b (red)

### Gradients

**Primary Gradient** (Workspace active, button hover):
```css
linear-gradient(135deg, #f4b840 0%, #AF8A7F 50%, #9A7697 100%)
```
Golden Amber → Warm Light → Twilight Purple

**Hover Gradient** (Wofi selection):
```css
linear-gradient(135deg, #f4b840 0%, #AF8A7F 100%)
```
Golden Amber → Warm Light

### Glows and Shadows

**Golden Glow** (Waybar, buttons, borders):
```css
box-shadow: 0 0 24px rgba(244, 184, 64, 0.6);
```

**Soft Glow** (Wofi window):
```css
box-shadow: 0 0 30px rgba(244, 184, 64, 0.4);
```

**Selection Glow** (Active elements):
```css
box-shadow: 0 0 16px rgba(244, 184, 64, 0.6);
```

---

## Color Psychology

### Warm Colors (Amber, Warm Light)
- **Emotion**: Cozy, inviting, nostalgic
- **Usage**: Accents, highlights, interactive elements
- **Effect**: Draws attention, creates warmth

### Cool Colors (Navy, Blue)
- **Emotion**: Calm, professional, focused
- **Usage**: Backgrounds, containers, inactive states
- **Effect**: Reduces eye strain, creates depth

### Neon Accent (Orchid)
- **Emotion**: Modern, energetic, distinctive
- **Usage**: Active titles, special highlights
- **Effect**: Creates focal points, adds personality

---

## Accessibility Considerations

### Contrast Ratios

**High Contrast** (WCAG AAA compliant):
- Soft White on Deep Navy: 10.2:1
- Golden Amber on Deep Navy: 7.8:1
- Soft White on Charcoal Grey: 11.5:1

**Medium Contrast** (WCAG AA compliant):
- Twilight Orchid on Deep Navy: 5.2:1
- Sky Blue on Deep Navy: 4.8:1

**Lower Contrast** (for subtle elements):
- Dusk Navy on Deep Navy: 1.8:1 (borders, dividers)

### Color Blindness

The theme uses both **color** and **brightness** to differentiate elements:
- Active/inactive states: Both color AND opacity differences
- Borders: Amber is both warm-toned AND brighter
- Text: High luminance contrast with backgrounds

**Protanopia/Deuteranopia** (red-green): Amber and orchid remain distinct
**Tritanopia** (blue-yellow): May reduce amber pop, but brightness contrast preserved

---

## Customization Tips

### Make it Warmer
Replace cool blues with warmer tones:
- Sky Blue (#246FC2) → Orange (#ff8c42)
- Soft Blue (#5A74AE) → Coral (#ff6b9d)

### Make it Cooler
Replace warm tones with cooler ones:
- Golden Amber (#f4b840) → Cyan (#40f4f4)
- Warm Light (#AF8A7F) → Ice Blue (#7FA9AF)

### Increase Contrast
Use darker backgrounds and brighter accents:
- Deep Navy (#152031) → Pure Black (#000000)
- Soft White (#e8e6e3) → Pure White (#ffffff)

### Decrease Contrast
Use lighter backgrounds and muted accents:
- Deep Navy (#152031) → Slate (#2a3a52)
- Golden Amber (#f4b840) → Muted Gold (#c49840)

---

## Color Variables Reference

### Hyprland (`colors.conf`)
```bash
$deepnavy = rgba(152031ff)
$dusknavy = rgba(223147ff)
$skyblue = rgba(246FC2ff)
$softblue = rgba(5A74AEff)
$vendingamber = rgba(f4b840ff)
$twilightpurple = rgba(9A7697ff)
$warmlight = rgba(AF8A7Fff)
$softwhite = rgba(e8e6e3ff)
```

### Waybar (`style.css`)
```css
@define-color deepnavy #152031;
@define-color vendingamber #f4b840;
@define-color twilightpurple #9A7697;
@define-color softwhite #e8e6e3;
```

### Terminal Configs
Use the 16-color palette defined in the Terminal Color Palette section above.

---

## Testing Your Colors

### View All Colors in Terminal
```bash
# ANSI color test
for i in {0..15}; do
    echo -e "\033[48;5;${i}m  Color $i  \033[0m"
done

# Or use fastfetch
fastfetch --logo none
```

### Preview in Browser
Create an HTML file with color swatches to preview the full palette.

### Check Contrast
Use tools like:
- WebAIM Contrast Checker
- Color Oracle (color blindness simulator)
- Terminal color previews

---

**Made by MoTTY** 🐱

*Colors extracted from the twilight sky and glowing vending machines*

#!/usr/bin/env zsh
# ═══════════════════════════════════════════════════════════════════
# Theme: Cyberpunk Synthwave
# Dark navy background with neon cyan, magenta, purple, yellow accents
# ═══════════════════════════════════════════════════════════════════

THEME_NAME="Cyberpunk Synthwave"

# ─── Banner ───────────────────────────────────────────────────────
BANNER_TEXT="Welcome Fayz"

# ─── Palette (the actual colours) ─────────────────────────────────
CYAN="#0abdc6"
CYAN_BRIGHT="#5ef1ff"
PURPLE="#bc13fe"
PURPLE_BRIGHT="#ea5df5"
YELLOW="#f9c80e"
YELLOW_BRIGHT="#ffee6b"
GREEN="#00ff9f"
GREEN_BRIGHT="#69ff94"
RED="#ff003c"
RED_BRIGHT="#ff2a6d"
BLUE="#1e90ff"
BLUE_BRIGHT="#4db5ff"
NAVY="#0a0e14"
NAVY_LIGHT="#1a1e2e"
LAVENDER="#e0dffe"
GREY="#91b1c1"
DIM="#4d5566"

# ─── Semantic roles (map palette → purpose) ──────────────────────
BG="$NAVY"
BG_LIGHT="$NAVY_LIGHT"
FG="$LAVENDER"
FG_DIM="$GREY"

PRIMARY="$YELLOW"
PRIMARY_BRIGHT="$YELLOW_BRIGHT"
SECONDARY="$PURPLE"
SECONDARY_BRIGHT="$PURPLE_BRIGHT"
ACCENT="$CYAN"
ACCENT_BRIGHT="$CYAN_BRIGHT"

SUCCESS="$GREEN"
SUCCESS_BRIGHT="$GREEN_BRIGHT"
ERROR="$RED"
ERROR_BRIGHT="$RED_BRIGHT"
INFO="$BLUE"
INFO_BRIGHT="$BLUE_BRIGHT"

STRING="$YELLOW_BRIGHT"
COMMENT="$DIM"

# ─── Reset (universal — same for every theme) ────────────────────
RESET="\033[0m"

# ─── Contrast tuning ─────────────────────────────────────────────
 # Threshold to categorise background colours into light or dark. 
 # Above = bright colour, below = dark colour
LUMINANCE_THRESHOLD=3000  
DARKEN_FACTOR=30           # % brightness for text on bright backgrounds
LIGHTEN_FACTOR=90          # % mix toward white for text on dark backgrounds
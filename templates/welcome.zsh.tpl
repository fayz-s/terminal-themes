#!/usr/bin/env zsh
# ═══════════════════════════════════════════════════════════════════
# Welcome Banner — Generated from: ${THEME_NAME}
# Do not edit — modify the theme file and run theme-switch instead
# ═══════════════════════════════════════════════════════════════════

__block_art() {
    # Renders input string as 6-row block art using built-in character map.
    # Each glyph is 6 rows tall. Glyphs are joined side-by-side with 1-col gap.
    # Supports A-Z, 0-9, space, and common punctuation.
    local input="${(U)1}"  # uppercase the input

    # Character map — each entry is 6 lines delimited by "|"
    typeset -A charmap
    charmap=(
        [A]=" █████╗  |██╔══██╗|███████║|██╔══██║|██║  ██║|╚═╝  ╚═╝"
        [B]="██████╗ |██╔══██╗|██████╔╝|██╔══██╗|██████╔╝|╚═════╝ "
        [C]=" ██████╗|██╔════╝|██║     |██║     |╚██████╗| ╚═════╝"
        [D]="██████╗ |██╔══██╗|██║  ██║|██║  ██║|██████╔╝|╚═════╝ "
        [E]="███████╗|██╔════╝|█████╗  |██╔══╝  |███████╗|╚══════╝"
        [F]="███████╗|██╔════╝|█████╗  |██╔══╝  |██║     |╚═╝     "
        [G]=" ██████╗ |██╔════╝ |██║  ███╗|██║   ██║|╚██████╔╝| ╚═════╝ "
        [H]="██╗  ██╗|██║  ██║|███████║|██╔══██║|██║  ██║|╚═╝  ╚═╝"
        [I]="██╗|██║|██║|██║|██║|╚═╝"
        [J]="     ██╗|     ██║|     ██║|██╗  ██║|╚█████╔╝| ╚════╝ "
        [K]="██╗  ██╗|██║ ██╔╝|█████╔╝ |██╔═██╗ |██║  ██╗|╚═╝  ╚═╝"
        [L]="██╗     |██║     |██║     |██║     |███████╗|╚══════╝"
        [M]="███╗   ███╗|████╗ ████║|██╔████╔██║|██║╚██╔╝██║|██║ ╚═╝ ██║|╚═╝     ╚═╝"
        [N]="███╗   ██╗|████╗  ██║|██╔██╗ ██║|██║╚██╗██║|██║ ╚████║|╚═╝  ╚═══╝"
        [O]=" ██████╗ |██╔═══██╗|██║   ██║|██║   ██║|╚██████╔╝| ╚═════╝ "
        [P]="██████╗ |██╔══██╗|██████╔╝|██╔═══╝ |██║     |╚═╝     "
        [Q]=" ██████╗ |██╔═══██╗|██║   ██║|██║▄▄ ██║|╚██████╔╝| ╚══▀▀═╝ "
        [R]="██████╗ |██╔══██╗|██████╔╝|██╔══██╗|██║  ██║|╚═╝  ╚═╝"
        [S]="███████╗|██╔════╝|███████╗|╚════██║|███████║|╚══════╝"
        [T]="████████╗|╚══██╔══╝|   ██║   |   ██║   |   ██║   |   ╚═╝   "
        [U]="██╗   ██╗|██║   ██║|██║   ██║|██║   ██║|╚██████╔╝| ╚═════╝ "
        [V]="██╗   ██╗|██║   ██║|██║   ██║|╚██╗ ██╔╝| ╚████╔╝ |  ╚═══╝  "
        [W]="██╗    ██╗|██║    ██║|██║ █╗ ██║|██║███╗██║|╚███╔███╔╝| ╚══╝╚══╝ "
        [X]="██╗  ██╗|╚██╗██╔╝| ╚███╔╝ | ██╔██╗ |██╔╝ ██╗|╚═╝  ╚═╝"
        [Y]="██╗   ██╗|╚██╗ ██╔╝| ╚████╔╝ |  ╚██╔╝  |   ██║   |   ╚═╝   "
        [Z]="███████╗|╚══███╔╝|  ███╔╝ | ███╔╝  |███████╗|╚══════╝"
        [0]=" ██████╗ |██╔═══██╗|██║   ██║|██║   ██║|╚██████╔╝| ╚═════╝ "
        [1]=" ██╗|███║|╚██║| ██║| ██║| ╚═╝"
        [2]="██████╗ |╚════██╗|  ███╔═╝| ██╔══╝ |███████╗|╚══════╝"
        [3]="██████╗ |╚════██╗| █████╔╝|╚════██╗|██████╔╝|╚═════╝ "
        [4]="██╗  ██╗|██║  ██║|███████║|╚════██║|     ██║|     ╚═╝"
        [5]="███████╗|██╔════╝|███████╗|╚════██║|███████║|╚══════╝"
        [6]=" ██████╗|██╔════╝|███████╗|██╔══██║|╚█████╔╝| ╚════╝ "
        [7]="███████╗|╚════██║|    ██╔╝|   ██╔╝ |   ██║  |   ╚═╝  "
        [8]=" █████╗ |██╔══██╗|╚█████╔╝|██╔══██╗|╚█████╔╝| ╚════╝ "
        [9]=" █████╗ |██╔══██╗|╚██████╗| ╚═══██║| █████╔╝| ╚════╝ "
        [" "]="  |  |  |  |   |  "
        [.]="   |   |   |   |██╗|╚═╝"
        [!]="██╗|██║|██║|╚═╝|██╗|╚═╝"
        [-]="      |      |█████╗|╚════╝|      |      "
        [_]="        |        |        |        |████████|╚═══════╝"
    )

    # Split each character's glyph into rows, normalising width per glyph
    local -a row1 row2 row3 row4 row5 row6
    local i char glyph glyph_width _p
    local -a parts
    for (( i=1; i<=${#input}; i++ )); do
        char="${input[$i]}"
        glyph="${charmap[$char]}"
        if [[ -z "$glyph" ]]; then
            glyph="${charmap[" "]}"
        fi
        # Split on "|"
        parts=("${(@s:|:)glyph}")

        # Find max width across all 6 rows of this glyph
        glyph_width=0
        for _p in "${parts[@]}"; do
            (( ${#_p} > glyph_width )) && glyph_width=${#_p}
        done

        # Pad each row to glyph_width
        row1+=("${(r:$glyph_width:: :)parts[1]}")
        row2+=("${(r:$glyph_width:: :)parts[2]}")
        row3+=("${(r:$glyph_width:: :)parts[3]}")
        row4+=("${(r:$glyph_width:: :)parts[4]}")
        row5+=("${(r:$glyph_width:: :)parts[5]}")
        row6+=("${(r:$glyph_width:: :)parts[6]}")
    done

    # Join rows with single-space separator and print
    local sep=""
    printf '%s\n' "${(pj:$sep:)row1}"
    printf '%s\n' "${(pj:$sep:)row2}"
    printf '%s\n' "${(pj:$sep:)row3}"
    printf '%s\n' "${(pj:$sep:)row4}"
    printf '%s\n' "${(pj:$sep:)row5}"
    printf '%s\n' "${(pj:$sep:)row6}"
}

welcome_banner() {
    local text="${1:-${BANNER_TEXT}}"
    local PRIMARY=$'\033[38;2;${PRIMARY_RGB}m'
    local SECONDARY=$'\033[38;2;${SECONDARY_RGB}m'
    local ACCENT=$'\033[38;2;${ACCENT_RGB}m'
    local SUCCESS=$'\033[38;2;${SUCCESS_RGB}m'
    local COMMENT=$'\033[38;2;${COMMENT_RGB}m'
    local RESET=$'${RESET}'

    # Generate block art lines
    local art
    art=$(__block_art "$text")

    # Calculate box width from longest art line (minimum 80)
    local max_width=0
    while IFS= read -r line; do
        (( ${#line} > max_width )) && max_width=${#line}
    done <<< "$art"
    local box_width=$(( max_width + 6 ))
    (( box_width < 80 )) && box_width=80

    # Build border and padding strings
    local inner_width=$(( box_width - 2 ))
    local h_border="${(l:$inner_width::═:)}"
    local empty_padding="${(l:$inner_width:: :)}"

    echo ""
    echo "$SECONDARY╔${h_border}╗$RESET"
    echo "$SECONDARY║$RESET${empty_padding}$SECONDARY║$RESET"

    # Print each art line, padded to fit inside the box
    while IFS= read -r line; do
        local pad_right=$(( inner_width - ${#line} - 2 ))
        (( pad_right < 0 )) && pad_right=0
        printf "%s  %s%s%s%*s%s\n" \
            "$SECONDARY║$RESET" "$PRIMARY" "$line" "$RESET" "$pad_right" "" "$SECONDARY║$RESET"
    done <<< "$art"

    echo "$SECONDARY║$RESET${empty_padding}$SECONDARY║$RESET"
    echo "$SECONDARY╚${h_border}╝$RESET"
    echo ""
    echo "  $COMMENT━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$RESET"
    echo ""

    # System info via fastfetch
    if command -v fastfetch &>/dev/null; then
        fastfetch
    fi

    echo ""
    echo "  $SUCCESS▶$RESET $ACCENT$(date '+%A, %d %B %Y — %H:%M')$RESET"
    echo "  $SUCCESS▶$RESET $PRIMARY""Ready to hack.$RESET"
    echo ""
}

# Run on source
welcome_banner

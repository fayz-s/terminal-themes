# ═══════════════════════════════════════════════════════════════════
# STARSHIP PROMPT — Generated from: ${THEME_NAME}
# Do not edit — modify the theme file and run theme-switch instead
# ═══════════════════════════════════════════════════════════════════

# ─── Style conventions used in this file ──────────────────────────
#
# Segment style:  "bold bg:<colour> fg:${FG_FOR_<colour>}"
#   Each powerline segment uses bold text, a coloured background,
#   and an auto-computed contrasting foreground (dark text on light
#   backgrounds, light text on dark backgrounds).
#
# Trailing arrow: "[](bg:<next> fg:<current>)"
#   A powerline transition glyph. The fg matches the current segment's
#   bg, and the bg matches the next segment's bg — creating the
#   angled separator effect.
#
# Terminator arrow: "[](fg:<current>)"
#   A powerline glyph with no bg — fades the segment into the
#   terminal background. Used when the chain ends.
#
# Conditional arrows:
#   Custom modules with `when` commands handle transitions between
#   always-visible and conditional segments (e.g., directory → git).
#   This avoids orphaned arrows when optional segments don't render.

format = """
$username\
$directory\
${custom.arrow_to_git}\
${custom.arrow_dir_end}\
$git_branch\
$git_status\
${custom.arrow_git_end}\
$python\
$nodejs\
$java\
$docker_context\
$kubernetes\
$cmd_duration\
$line_break\
$character"""

add_newline = true

# ─── Prompt character ─────────────────────────────────────────────

[character]
success_symbol = "[❯](bold ${SUCCESS})"
error_symbol = "[❯](bold ${ERROR})"
vimcmd_symbol = "[❮](bold ${SECONDARY})"

# ─── Always-visible segments ──────────────────────────────────────
# These form the fixed powerline chain: user → directory

[username]
style_user = "bold bg:${PRIMARY} fg:${FG_FOR_PRIMARY}"
style_root = "bold bg:${PRIMARY} fg:${ERROR}"
format = "[ $user ]($style)[](bg:${SECONDARY} fg:${PRIMARY})"
show_always = true

[directory]
format = "[  $path ](bold bg:${SECONDARY} fg:${FG_FOR_SECONDARY})"
truncation_length = 1
truncate_to_repo = false
read_only = " 󰄾"
read_only_style = "${ERROR}"

# ─── Conditional arrows: directory boundary ───────────────────────
# Exactly one of these renders based on git repo presence.

[custom.arrow_to_git]
when = "git rev-parse --is-inside-work-tree 2>/dev/null"
format = "[](bg:${ACCENT} fg:${SECONDARY})"
command = ""
description = "Transition arrow from directory into git segment"

[custom.arrow_dir_end]
when = '! git rev-parse --is-inside-work-tree 2>/dev/null'
format = "[  ](fg:${SECONDARY})"
command = ""
description = "Terminator arrow after directory (no git)"

# ─── Git segment (conditional — only in git repos) ────────────────

[git_branch]
symbol = ""
format = "[ $symbol $branch(:$remote_branch) ](bold bg:${ACCENT} fg:${FG_FOR_ACCENT})"
truncation_length = 30
truncation_symbol = "…"

[git_status]
format = "[$all_status$ahead_behind ](bold bg:${ACCENT} fg:${FG_FOR_ACCENT})"
conflicted = "⚡"
ahead = "⇡${count}"
behind = "⇣${count}"
diverged = "⇕⇡${ahead_count}⇣${behind_count}"
untracked = "?${count}"
stashed = "*${count}"
modified = "!${count}"
staged = "+${count}"
renamed = "»${count}"
deleted = "✘${count}"

# ─── Conditional arrow: git terminator ────────────────────────────

[custom.arrow_git_end]
when = "git rev-parse --is-inside-work-tree 2>/dev/null"
format = "[  ](fg:${ACCENT})"
command = ""
description = "Terminator after git"

# ─── Python (conditional — pill when venv active) ─────────────────

[python]
disabled = false
symbol = " "
format = '[$symbol $virtualenv ](fg:${YELLOW})'
detect_extensions = []
detect_files = []
detect_folders = []
pyenv_version_name = false

# ─── Floating modules (no powerline arrows, just styled text) ─────

[nodejs]
symbol = ""
format = "[$symbol ($version)](${SUCCESS_BRIGHT}) "

[java]
symbol = ""
format = "[$symbol ($version)](${ERROR_BRIGHT}) "

[docker_context]
symbol = "🐳"
format = "[$symbol $context](${INFO_BRIGHT}) "

[kubernetes]
disabled = false
symbol = "⎈"
format = "[$symbol  $context(/$namespace)](${BLUE}) "

[[kubernetes.contexts]]
context_pattern = ".+/(?P<suffix>.+)"
context_alias = "$suffix"

[cmd_duration]
min_time = 2_000
format = "[ 󱍧  $duration](${FG_DIM}) "

# ─── Disabled / hidden modules ────────────────────────────────────

[aws]
disabled = true
symbol = "☁️"
format = "[$symbol ($profile )(\\($region\\) )](${ACCENT})"

[package]
disabled = true

-- ═══════════════════════════════════════════════════════════════════
-- WEZTERM CONFIG — Generated from: ${THEME_NAME}
-- Do not edit — modify the theme file and run theme-switch instead
-- ═══════════════════════════════════════════════════════════════════

local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- ─── Font ─────────────────────────────────────────────────────────
config.font = wezterm.font("JetBrainsMono Nerd Font")
config.font_size = 13.0

-- ─── Cursor ───────────────────────────────────────────────────────
config.default_cursor_style = "BlinkingBar"
config.cursor_thickness = 1.5

-- ─── Scrollback ───────────────────────────────────────────────────
config.scrollback_lines = 10000

-- ─── Window ───────────────────────────────────────────────────────
config.window_padding = {
  left = 8,
  right = 8,
  top = 8,
  bottom = 8,
}
config.initial_cols = 120
config.initial_rows = 35
config.window_close_confirmation = "NeverPrompt"
config.window_background_opacity = 0.95
config.macos_window_background_blur = 20

-- ─── Tab bar ──────────────────────────────────────────────────────
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = true

-- ─── macOS specific ──────────────────────────────────────────────
config.send_composed_key_when_left_alt_is_pressed = false
config.send_composed_key_when_right_alt_is_pressed = true

-- ─── Bell ─────────────────────────────────────────────────────────
config.audible_bell = "Disabled"

-- ─── Colour scheme ───────────────────────────────────────────────
config.colors = {
  foreground = "${FG}",
  background = "${BG}",
  cursor_bg = "${PRIMARY}",
  cursor_fg = "${BG}",
  cursor_border = "${PRIMARY}",
  selection_fg = "${BG}",
  selection_bg = "${PRIMARY}",

  tab_bar = {
    background = "${BG}",
    active_tab = {
      bg_color = "${PRIMARY}",
      fg_color = "${BG}",
    },
    inactive_tab = {
      bg_color = "${BG_LIGHT}",
      fg_color = "${FG_DIM}",
    },
    inactive_tab_hover = {
      bg_color = "${BG_LIGHT}",
      fg_color = "${FG}",
    },
  },

  ansi = {
    "${BG}",           -- black
    "${ERROR}",        -- red
    "${SUCCESS}",      -- green
    "${ACCENT}",       -- yellow
    "${INFO}",         -- blue
    "${SECONDARY}",    -- magenta
    "${PRIMARY}",      -- cyan
    "${FG_DIM}",       -- white
  },
  brights = {
    "${BG_LIGHT}",     -- bright black
    "${ERROR_BRIGHT}", -- bright red
    "${SUCCESS_BRIGHT}", -- bright green
    "${ACCENT_BRIGHT}",  -- bright yellow
    "${INFO_BRIGHT}",    -- bright blue
    "${SECONDARY_BRIGHT}", -- bright magenta
    "${PRIMARY_BRIGHT}",   -- bright cyan
    "${FG}",               -- bright white
  },
}

return config

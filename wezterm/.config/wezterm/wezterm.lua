-- Pull in the wezterm API
local wezterm = require 'wezterm'

local config = wezterm.config_builder()

-- Appearance
config.font = wezterm.font 'FantasqueSansM Nerd Font Mono'
-- config.font = wezterm.font 'Iosevka Nerd Font Mono'
config.font_size = 11.25
config.color_scheme = 'rose-pine-moon'

-- Transparency (window blur comes from sway's 'blur enable')
-- config.window_background_opacity = 0.85
-- config.text_background_opacity = 0.7

-- Window geometry
config.initial_cols = 120
config.initial_rows = 28

-- Kill the leftover-pixel strip on the right/bottom.
-- Terminal cells are fixed-size, so a window that isn't an exact
-- multiple of the cell size leaves a gap painted with the window
-- background. Centering spreads the remainder instead of dumping
-- it all on the right edge (upstream issues #3037, #653, #7113).
config.window_padding = {
    left = 2,
    right = 2,
    top = 2,
    bottom = 2,
}

config.use_resize_increments = true
config.window_content_alignment = {
    horizontal = 'Center',
    vertical = 'Center',
}

-- Misc quality-of-life
-- Scrollbar disabled: mouse wheel, touchpad, and Shift+PageUp/PageDown
-- still scroll; this just removes the visual bar on the right edge.
config.enable_scroll_bar = false
config.enable_tab_bar = false

-- Kitty keyboard protocol: lets TUI apps tell shift+enter apart from enter.
-- Without this WezTerm sends both as plain CR and shift+enter is invisible.
config.enable_kitty_keyboard = true

-- Frame pacing
-- On Wayland max_fps is ignored: the compositor drives frame callbacks,
-- so frames lock to the output refresh (60 Hz on eDP-1). Set anyway so
-- X11 sessions are still capped.
config.max_fps = 60

-- Cursor blink / visual bell easing. Defaults to 10, which makes the
-- blink look steppy on a 60 Hz panel; raise it to match the display.
-- Only meaningful on the GPU renderer (see front_end below).
config.animation_fps = 60

-- Rendering backend: GPU rasterization over EGL on Mesa. This is the
-- default; pinned so a driver hiccup can't silently drop to the
-- CPU-based Software fallback without you noticing.
config.front_end = 'OpenGL'
config.prefer_egl = true

return config

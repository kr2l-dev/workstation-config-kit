local wezterm = require("wezterm")

local config = wezterm.config_builder()

local keybindings = require 'keybindings'
-- keybindings.apply_to_config(config)

config.window_close_confirmation = 'NeverPrompt'
config.scrollback_lines = 20000

config.initial_cols = 120
config.initial_rows = 50

-- -----------------------------------------------------------------------------
-- Шрифты
-- -----------------------------------------------------------------------------

config.font = wezterm.font_with_fallback {
  { family = 'JetBrains Mono', weight = 'ExtraLight' },
  { family = 'JetBrainsMono Nerd Font', weight = 'Regular' },
  { family = 'FiraCode Nerd Font', weight = 'Regular' },
  { family = 'Symbols Nerd Font Mono', scale = 0.90 },
  { family = 'Apple Color Emoji', scale = 0.90 },
}

config.font_size = 13
config.line_height = 1.00
config.harfbuzz_features = { 'calt=1', 'clig=1', 'liga=1' }

-- -----------------------------------------------------------------------------
-- Внешний вид
-- -----------------------------------------------------------------------------

config.color_scheme = 'Dark Pastel'

-- вкладки и окна в один ряд
config.window_decorations = 'INTEGRATED_BUTTONS|RESIZE'
config.integrated_title_button_style = 'MacOsNative'
config.integrated_title_button_alignment = 'Left'
config.integrated_title_buttons = { 'Close', 'Hide', 'Maximize' }

-- прозрачность фона окна
config.window_background_opacity = 0.80
-- прозрачность фона текста (если текст с фоном)
config.text_background_opacity = 0.6
-- размытие фона при прозрачности
config.macos_window_background_blur = 7

config.animation_fps = 30

config.default_cursor_style = 'BlinkingBar'
config.cursor_thickness = "2px"

--[[
-- [не дефолт] Неактивные panes немного приглушаются, чтобы активная область читалась быстрее.
config.inactive_pane_hsb = {
  saturation = 0.50,
  brightness = 0.90,
}
]]


function basename(s)
  return string.gsub(s, '(.*[/\\])(.*)', '%2')
end

wezterm.on('update-right-status', function(window, pane)
  window:set_right_status(basename(pane:get_foreground_process_name()) .. '    ')
end)

return config

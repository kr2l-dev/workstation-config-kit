-- ~/.config/wezterm/keybindings.lua
-- Клавиши и мышиные биндинги для WezTerm.
-- Этот файл подключается из wezterm.lua через:
--   local keybindings = require 'keybindings'
--   keybindings.apply_to_config(config)
--
-- Маркировка в комментариях:
--   [новое]      пользовательский binding/table, не штатный дефолтный параметр.
--   [не дефолт]  значение намеренно отличается от дефолта WezTerm.

-- Подключаем API WezTerm.
local wezterm = require 'wezterm'

-- Короткий алиас для wezterm.action, чтобы биндинги читались компактнее.
local act = wezterm.action

-- Таблица-модуль, которую вернёт require('keybindings').
local Keybindings = {}

-- [новое] Применяет все биндинги к переданному config из wezterm.lua.
function Keybindings.apply_to_config(config)
  -- [новое] Tmux-like leader: сначала Ctrl-a, потом команда.
  config.leader = { key = 'a', mods = 'CTRL', timeout_milliseconds = 1200 }

  -- [новое] Дополнительные клавиатурные биндинги. Дефолтные биндинги WezTerm не отключаем.
  config.keys = {
    -- [новое] Ctrl-a Ctrl-a отправляет настоящий Ctrl-a в shell/program.
    { key = 'a', mods = 'LEADER|CTRL', action = act.SendKey { key = 'a', mods = 'CTRL' } },

    -- [новое] Cmd+T создаёт новый таб в текущем домене.
    { key = 't', mods = 'CMD', action = act.SpawnTab 'CurrentPaneDomain' },

    -- [новое] Cmd+W закрывает текущий таб с подтверждением.
    { key = 'w', mods = 'CMD', action = act.CloseCurrentTab { confirm = true } },

    -- [новое] Cmd+Enter переключает fullscreen.
    { key = 'Enter', mods = 'CMD', action = act.ToggleFullScreen },

    -- [новое] Cmd+Shift+P открывает command palette.
    { key = 'p', mods = 'CMD|SHIFT', action = act.ActivateCommandPalette },

    -- [новое] Cmd+F запускает поиск в scrollback.
    { key = 'f', mods = 'CMD', action = act.Search { CaseSensitiveString = '' } },

    -- [новое] Cmd+Shift+← переключает на предыдущий таб.
    { key = 'LeftArrow', mods = 'CMD|SHIFT', action = act.ActivateTabRelative(-1) },

    -- [новое] Cmd+Shift+→ переключает на следующий таб.
    { key = 'RightArrow', mods = 'CMD|SHIFT', action = act.ActivateTabRelative(1) },

    -- [новое] Leader+p открывает command palette.
    { key = 'p', mods = 'LEADER', action = act.ActivateCommandPalette },

    -- [новое] Leader+Space открывает launcher.
    { key = 'Space', mods = 'LEADER', action = act.ShowLauncher },

    -- [новое] Leader+d открывает debug overlay.
    { key = 'd', mods = 'LEADER', action = act.ShowDebugOverlay },

    -- [новое] Leader+c создаёт новый таб.
    { key = 'c', mods = 'LEADER', action = act.SpawnTab 'CurrentPaneDomain' },

    -- [новое] Leader+x закрывает текущий таб с подтверждением.
    { key = 'x', mods = 'LEADER', action = act.CloseCurrentTab { confirm = true } },

    -- [новое] Leader+n переключает на следующий таб.
    { key = 'n', mods = 'LEADER', action = act.ActivateTabRelative(1) },

    -- [новое] Leader+b переключает на предыдущий таб.
    { key = 'b', mods = 'LEADER', action = act.ActivateTabRelative(-1) },

    -- [новое] Leader+1..8 переключают на табы 1..8.
    { key = '1', mods = 'LEADER', action = act.ActivateTab(0) },
    { key = '2', mods = 'LEADER', action = act.ActivateTab(1) },
    { key = '3', mods = 'LEADER', action = act.ActivateTab(2) },
    { key = '4', mods = 'LEADER', action = act.ActivateTab(3) },
    { key = '5', mods = 'LEADER', action = act.ActivateTab(4) },
    { key = '6', mods = 'LEADER', action = act.ActivateTab(5) },
    { key = '7', mods = 'LEADER', action = act.ActivateTab(6) },
    { key = '8', mods = 'LEADER', action = act.ActivateTab(7) },

    -- [новое] Leader+9 переключает на последний таб.
    { key = '9', mods = 'LEADER', action = act.ActivateTab(-1) },

    -- [новое] Leader+Shift+| делит pane вертикальной границей: новый pane справа.
    { key = '|', mods = 'LEADER|SHIFT', action = act.SplitPane { direction = 'Right', size = { Percent = 50 } } },

    -- [новое] Leader+- делит pane горизонтальной границей: новый pane снизу.
    { key = '-', mods = 'LEADER', action = act.SplitPane { direction = 'Down', size = { Percent = 50 } } },

    -- [новое] Leader+z разворачивает/сворачивает текущий pane внутри таба.
    { key = 'z', mods = 'LEADER', action = act.TogglePaneZoomState },

    -- [новое] Leader+q включает выбор pane по цифрам.
    { key = 'q', mods = 'LEADER', action = act.PaneSelect { alphabet = '1234567890' } },

    -- [новое] Leader+w закрывает текущий pane с подтверждением.
    { key = 'w', mods = 'LEADER', action = act.CloseCurrentPane { confirm = true } },

    -- [новое] Leader+h/j/k/l перемещают фокус между panes как в vim/tmux.
    { key = 'h', mods = 'LEADER', action = act.ActivatePaneDirection 'Left' },
    { key = 'j', mods = 'LEADER', action = act.ActivatePaneDirection 'Down' },
    { key = 'k', mods = 'LEADER', action = act.ActivatePaneDirection 'Up' },
    { key = 'l', mods = 'LEADER', action = act.ActivatePaneDirection 'Right' },

    -- [новое] Leader+r включает режим изменения размера pane.
    {
      key = 'r',
      mods = 'LEADER',
      action = act.ActivateKeyTable {
        name = 'resize_pane',
        one_shot = false,
        timeout_milliseconds = 3000,
      },
    },

    -- [новое] Leader+[ включает copy mode.
    { key = '[', mods = 'LEADER', action = act.ActivateCopyMode },

    -- [новое] Leader+/ запускает поиск.
    { key = '/', mods = 'LEADER', action = act.Search { CaseSensitiveString = '' } },

    -- [новое] Cmd++ увеличивает размер шрифта.
    { key = '+', mods = 'CMD', action = act.IncreaseFontSize },

    -- [новое] Cmd+- уменьшает размер шрифта.
    { key = '-', mods = 'CMD', action = act.DecreaseFontSize },

    -- [новое] Cmd+0 сбрасывает размер шрифта.
    { key = '0', mods = 'CMD', action = act.ResetFontSize },

    -- [новое] Leader+Shift+R вручную перечитывает конфиг.
    { key = 'R', mods = 'LEADER|SHIFT', action = act.ReloadConfiguration },
  }

  -- [новое] Таблица клавиш для режима изменения размеров pane.
  config.key_tables = {
    resize_pane = {
      -- [новое] h/j/k/l меняют размер текущего pane.
      { key = 'h', action = act.AdjustPaneSize { 'Left', 3 } },
      { key = 'j', action = act.AdjustPaneSize { 'Down', 3 } },
      { key = 'k', action = act.AdjustPaneSize { 'Up', 3 } },
      { key = 'l', action = act.AdjustPaneSize { 'Right', 3 } },

      -- [новое] Стрелки делают то же самое, если не хочется использовать hjkl.
      { key = 'LeftArrow', action = act.AdjustPaneSize { 'Left', 3 } },
      { key = 'DownArrow', action = act.AdjustPaneSize { 'Down', 3 } },
      { key = 'UpArrow', action = act.AdjustPaneSize { 'Up', 3 } },
      { key = 'RightArrow', action = act.AdjustPaneSize { 'Right', 3 } },

      -- [новое] Escape/Enter выходят из режима resize.
      { key = 'Escape', action = 'PopKeyTable' },
      { key = 'Enter', action = 'PopKeyTable' },
    },
  }

  -- [новое] Мышиные биндинги.
  config.mouse_bindings = {
    -- [новое] Cmd+click открывает ссылку под курсором.
    {
      event = { Up = { streak = 1, button = 'Left' } },
      mods = 'CMD',
      action = act.OpenLinkAtMouseCursor,
    },

    -- [новое] Right click вставляет из clipboard.
    {
      event = { Up = { streak = 1, button = 'Right' } },
      mods = 'NONE',
      action = act.PasteFrom 'Clipboard',
    },
  }
end

-- Возвращаем модуль с функцией apply_to_config.
return Keybindings

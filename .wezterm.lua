-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

config = {
    automatically_reload_config = true,
    default_prog = {"C:/Windows/System32/WindowsPowerShell/v1.0/powershell.exe"},
    enable_tab_bar = false,
    window_decorations = "RESIZE",
    color_scheme = "Catppuccin Mocha",
    font = wezterm.font("JetBrainsMono Nerd Font"),
}

local mux = wezterm.mux

wezterm.on('gui-startup', function(cmd)
  local tab, pane, window = mux.spawn_window(cmd or {})
  window:gui_window():maximize()
end)

-- Finally, return the configuration to wezterm:
return config

local wezterm = require("wezterm")
local mux = wezterm.mux
local action = wezterm.action
local config = wezterm.config_builder()

-- Appearance
config.color_scheme = "Galaxy"
config.window_background_opacity = 0.95
config.font = wezterm.font_with_fallback({
  "NotoMono NF",
  "UbuntuMono Nerd Font",
  "Cascadia Mono",
})
config.font_size = 10.0
config.command_palette_font_size = config.font_size
config.window_frame = {
  font = config.font,
}

-- WSL Ubuntu 24.04 LTS setup
config.wsl_domains = {
  {
    name = "WSL:Ubuntu 24.04 LTS",
    distribution = "Ubuntu-24.04",
    default_cwd = "~",
  },
}
-- MSYS2 setup
config.launch_menu = {
  {
    label = "MSYS2",
    args = { "C:/msys64/usr/bin/bash.exe", "-i", "-l" },
    cwd = "/c/Users/aeisele",
  },
  {
    label = "Git Bash",
    args = { "C:/Program Files/Git/bin/bash.exe", "--login", "-i" },
    cwd = os.getenv("USERPROFILE"),
  },
}

-- Default to git prompt
config.default_prog = { "C:/Program Files/Git/bin/bash.exe", "--login", "-i" }

-- UI
config.tab_bar_at_bottom = true
config.use_fancy_tab_bar = true

-- Leader key
config.leader = {
  key = "a",
  mods = "CTRL",
  timeout_milliseconds = 2000,
}

-- Key bindings
config.keys = {
  { key = "l", mods = "LEADER", action = action.ShowLauncher },
  -- new tab
  { key = "t", mods = "LEADER", action = action.SpawnTab("DefaultDomain") },
  -- enter a name for a tab
  {
    key = ",",
    mods = "LEADER",
    action = action.PromptInputLine({
      description = "Enter new name for tab",
      action = wezterm.action_callback(function(window, pane, line)
        if line then
          window:active_tab():set_title(line)
        end
      end),
    }),
  },
  -- move between tabs
  { key = "n", mods = "LEADER",       action = action.ActivateTabRelative(1) },
  { key = "p", mods = "LEADER",       action = action.ActivateTabRelative(-1) },

  -- new window
  { key = "w", mods = "LEADER",       action = action.SpawnWindow },
  -- close window
  { key = "&", mods = "LEADER|SHIFT", action = action.CloseCurrentTab({ confirm = true }) },
  -- panel management
  { key = "s", mods = "LEADER",       action = action.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
  { key = "v", mods = "LEADER",       action = action.SplitVertical({ domain = "CurrentPaneDomain" }) },
  -- navigate between panels
  { key = "k", mods = "CTRL",         action = action({ ActivatePaneDirection = "Up" }) },
  { key = "j", mods = "CTRL",         action = action({ ActivatePaneDirection = "Down" }) },
  { key = "h", mods = "CTRL",         action = action({ ActivatePaneDirection = "Left" }) },
  { key = "l", mods = "CTRL",         action = action({ ActivatePaneDirection = "Right" }) },
}

config.enable_scroll_bar = true

return config

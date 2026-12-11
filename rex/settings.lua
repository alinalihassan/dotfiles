-- App settings, applied by "Apply Settings" in the command palette.

local settings = {
  -- Appearance
  { "interface.appearance.scheme", "dark" },
  { "interface.appearance.tint", true },
  { "interface.appearance.glass", true },

  -- Themes
  { "themes.dark.palette", "TokyoNight Night" },
  { "themes.light.palette", "TokyoNight Day" },

  -- Terminal
  { "terminal.typography.font", "JetBrainsMono Nerd Font Mono" },
  { "terminal.scrolling.smooth", true },
  { "terminal.colors.palette", false },
  { "terminal.colors.display_p3", false },

  -- Panes
  { "interface.panes.density", "comfortable" },
  { "interface.panes.headers", "always_show" },
  { "interface.active_panes.fade", "both" },

  -- Tabs
  { "interface.toolbar.layout", "left" },
  { "interface.tab_behavior.fill", true },
  { "interface.tabs.count", 3 },
  { "interface.tabs.color", "never" },
  { "interface.tabs.shell_icon_theme", "default" },
}

rex.action({
  name = "settings_apply",
  title = "Apply Settings",
  run = function()
    for _, setting in ipairs(settings) do
      rex.client.queue("client.setting." .. setting[1], { value = setting[2] })
    end
  end,
})

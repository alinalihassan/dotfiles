-- Rex for Mac defaults. All are unbound first, so a commented line is off.

local arrows = { "left", "right", "up", "down" }

for _, key in ipairs({
  "cmd+n", "shift+cmd+w", "ctrl+cmd+f",
  "shift+cmd+p", "cmd+,", "shift+cmd+,", "shift+cmd+u", "alt+shift+cmd+u", "shift+cmd+.",
  "shift+cmd+n", "cmd+k", "cmd+r",
  "cmd+t", "alt+cmd+w", "ctrl+tab", "shift+cmd+]", "ctrl+shift+tab", "shift+cmd+[",
  "ctrl+shift+pageup", "ctrl+shift+pagedown",
  "cmd+d", "shift+cmd+d", "cmd+enter", "cmd+]", "cmd+[",
  "alt+cmd+enter", "alt+cmd+m", "alt+shift+cmd+enter", "shift+cmd+enter", "cmd+p", "ctrl+cmd+i",
  "cmd+backspace", "alt+left", "alt+right", "cmd+y",
  "cmd+f", "cmd+g",
  "cmd+=", "shift+cmd+=", "cmd+-", "cmd+/", "cmd+.", "shift+cmd+s", "alt+cmd+t", "alt+shift+cmd+t",
}) do
  rex.unbind(key)
end
for i = 0, 9 do
  rex.unbind("cmd+[Digit" .. i .. "]")
end
for _, direction in ipairs(arrows) do
  for _, mods in ipairs({ "cmd+", "shift+cmd+", "alt+cmd+", "alt+shift+cmd+" }) do
    rex.unbind(mods .. direction)
  end
end

-- Window
rex.bind("cmd+n", "client.window.new")
rex.bind("shift+cmd+w", "client.window.close")
rex.bind("ctrl+cmd+f", "client.window.fullscreen.toggle")

-- App
rex.bind("shift+cmd+p", "client.palette.toggle")
rex.bind("cmd+,", "client.settings")
rex.bind("shift+cmd+,", "client.diagnostics")
rex.bind("shift+cmd+u", "client.update.accept")
rex.bind("alt+shift+cmd+u", "client.update.accept_when_idle")
rex.bind("shift+cmd+.", "client.notice.dismiss")

-- Sessions
rex.bind("shift+cmd+n", "session.new")
rex.bind("cmd+k", "session.switch")
rex.bind("cmd+r", "session.refresh")

-- Tabs
rex.bind("cmd+t", "client.tab.new")
rex.bind("alt+cmd+w", "client.tab.close")
rex.bind("ctrl+tab", "client.tab.next")
-- rex.bind("shift+cmd+]", "client.tab.next")
rex.bind("ctrl+shift+tab", "client.tab.previous")
-- rex.bind("shift+cmd+[", "client.tab.previous")
rex.bind("ctrl+shift+pageup", "client.tab.move.backward")
rex.bind("ctrl+shift+pagedown", "client.tab.move.forward")
for i = 1, 9 do
  rex.bind("cmd+[Digit" .. i .. "]", "client.tab.goto", { index = i })
end

-- Panes
-- rex.bind("cmd+d", "pane.split.right")
-- rex.bind("shift+cmd+d", "pane.split.down")
rex.bind("cmd+enter", "pane.split.auto")
rex.bind("cmd+]", "pane.focus_next")
rex.bind("cmd+[", "pane.focus_previous")
for _, direction in ipairs(arrows) do
  -- rex.bind("shift+cmd+" .. direction, "pane.split." .. direction)
  -- rex.bind("alt+cmd+" .. direction, "pane.focus." .. direction)
  rex.bind("alt+shift+cmd+" .. direction, "pane.move." .. direction)
end
rex.bind("alt+cmd+enter", "pane.float")
rex.bind("alt+cmd+m", "pane.minimize_floating")
rex.bind("alt+shift+cmd+enter", "pane.minimize_all_floating")
rex.bind("shift+cmd+enter", "pane.zoom")
rex.bind("cmd+p", "pane.go_to")
rex.bind("ctrl+cmd+i", "pane.insert_path")

-- Terminal
rex.bind("cmd+backspace", "pane.send_key", { key = "ctrl+u" })
rex.bind("cmd+left", "pane.send_key", { key = "ctrl+a" })
rex.bind("cmd+right", "pane.send_key", { key = "ctrl+e" })
rex.bind("alt+left", "pane.send_key", { key = "alt+b" })
rex.bind("alt+right", "pane.send_key", { key = "alt+f" })
rex.bind("cmd+up", "client.prompt.previous")
rex.bind("cmd+down", "client.prompt.next")
rex.bind("cmd+y", "client.quick_look")

-- Find
rex.bind("cmd+f", "client.find.open")
rex.bind("cmd+g", "client.find.next")

-- View
rex.bind("cmd+=", "client.font.increase")
-- rex.bind("shift+cmd+=", "client.font.increase")
rex.bind("cmd+-", "client.font.decrease")
rex.bind("cmd+[Digit0]", "client.font.reset")
-- rex.bind("cmd+/", "client.sidebar.toggle")
rex.bind("cmd+.", "client.sidebar.activity.toggle")
rex.bind("shift+cmd+s", "client.tab_style.toggle")
rex.bind("alt+cmd+t", "client.toolbar.reveal")
rex.bind("alt+shift+cmd+t", "client.pane_header.reveal")

-- Shared by two actions in the app, so left to it:
--   cmd+w        pane.close / client.close
--   shift+cmd+g  pane.go_to_directory / client.find.previous

-- Splits
rex.bind("shift+cmd+\\", "pane.split", { direction = "right" })
rex.bind("shift+cmd+-", "pane.split", { direction = "down" })

local RESIZE = 2 -- percent of the split

for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  rex.bind("shift+cmd+" .. key, "pane.focus", { direction = direction })
  rex.bind("ctrl+cmd+" .. key, "pane.resize", { direction = direction, amount = RESIZE })
end

-- Other
rex.bind("shift+cmd+r", "client.config.reload")
rex.bind("cmd+s", "client.sidebar.toggle")

-- Clipboard (migrated from Ghostty)
rex.bind("cmd+c", "pane.copy")
rex.bind("cmd+v", "pane.paste")
rex.bind("cmd+a", "pane.select_all")

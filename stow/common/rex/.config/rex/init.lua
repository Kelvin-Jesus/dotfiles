-- Migrated from tmux (~/.config/tmux/tmux.conf). Prefix: ctrl+space.

rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })

-- Splits and tabs
rex.bind("ctrl+space>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+space>-", "pane.split", { direction = "down" })
rex.bind("ctrl+space>c", "client.tab.new")

rex.bind("ctrl+space>r", "client.config.reload")

-- Resize and zoom
rex.bind("ctrl+space>j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+space>k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+space>l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("ctrl+space>h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+space>m", "pane.zoom")

-- tmux `bind -r`: ctrl+space then ctrl+r enters repeat mode; enter or escape leaves it
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+space>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/m", "pane.zoom")

-- Tabs without the prefix
rex.bind("alt+shift+h", "client.tab.previous")
rex.bind("alt+shift+l", "client.tab.next")

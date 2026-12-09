-- Herdr shortcuts. The prefix is Ctrl+B; press it twice to send Ctrl+B.
local function bind(prefix_key, direct_key, action, args)
  rex.bind("ctrl+b>" .. prefix_key, action, args)
  rex.bind("ctrl+shift+" .. direct_key, action, args)
end

rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })
bind("shift+x", "w", "client.tab.close")
bind("[", "[", "pane.copy_mode.enter")
bind("q", "q", "client.visibility.toggle")
bind("t", "t", "client.tab.new")
bind("enter", "enter", "session.new")
bind("n", "n", "client.tab.next")
bind("p", "p", "client.tab.previous")
bind("-", "-", "pane.split", { direction = "down" })
bind("/", "/", "pane.split", { direction = "right" })

rex.bind("ctrl+shift+j", "session.next")
rex.bind("ctrl+shift+down", "session.next")
rex.bind("ctrl+shift+k", "session.previous")
rex.bind("ctrl+shift+up", "session.previous")

for index = 1, 9 do
  bind(index, index, "client.tab.goto", { index = index })
end

local terminal = "com.superlogical.terminal"

-- Let smart-splits handle these keys inside Neovim; otherwise move in Rex.
for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  local function focus()
    local process = rex.block.call(terminal, "process", {})
    if process and process.foreground and process.foreground.name == "nvim" then
      return false
    end
    local _, err = rex.session.focus_direction{ direction = direction }
    if err then error(err, 0) end
    return true
  end
  rex.bind("ctrl+" .. key, focus)
  rex.bind("ctrl+" .. direction, focus)
  rex.bind("ctrl+b>" .. key, "pane.focus", { direction = direction, wrap = false })
end

rex.action{
  name = "edit_scrollback",
  title = "Edit Scrollback in Neovim",
  run = function(ctx)
    assert(ctx.block_id, "No focused terminal")
    local window, err = rex.session.new_window{
      window_label = "Scrollback",
      layout = rex.layout.block{
        flavor = terminal .. ".shell",
        options = {
          command = { "/bin/bash", "-o", "pipefail", "-c", [[
            export PATH="$HOME/.nix-profile/bin:$PATH"
            rex --autostart=false capture -b "$1" --trim --unwrap |
              nvim --cmd 'set nomodeline' -n -i NONE -
          ]], "scrollback", ctx.block_id },
        },
      },
    }
    if err then error(err, 0) end
    return { window_id = window.window_id }
  end,
}
bind("e", "e", "edit_scrollback")

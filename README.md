# macOS dotfiles

Install Homebrew and chezmoi. From the chezmoi source directory run
`brew bundle install --file=dot_Brewfile` before applying the templates.

Merge these tables into `~/.config/chezmoi/chezmoi.toml`. Keep your Git
identity and machine-specific choices in that local file.

```toml
[data.git]
name = "Your Name"
email = "you@example.org"

[data.rex]
shell = "" # auto-detect fish
global_key = "alt+space"
global_action = "client.quick_terminal.toggle"
font_name = "JetBrains Mono"
font_size = 13
appearance = "light"
sidebar = "left"
pin = "top"
height = 70
width = 100
auto_hide = true

[data.rex.navigation]
"alt+left" = "ctrl+a"
"alt+right" = "ctrl+e"
"cmd+left" = "alt+b"
"cmd+right" = "alt+f"

[data.rex.bindings]
# "cmd+shift+d" = "client.tab.new"
```

Run `chezmoi diff` and `chezmoi apply`. The shortcut template writes
`~/.config/rex/init.lua`. Use Rex key names such as `alt+space` and
[Mac actions](https://www.superlogical.com/rex/docs/reference/mac-actions).
Warp and Rex share the global shortcut. Quit one before opening the other.
The Warp modifier converts alt+space to alt-space and keeps other settings.

After changing bindings, run `rex config check` and, with Rex running,
`rex config reload` and `rex keymap`. Shortcuts recorded in the GUI take
precedence over Lua.

The macOS script writes selected Rex 1.0.2 preferences when the rendered
script changes. Restart Rex after changing these values. The preference
keys are internal and may change with Rex updates. To reapply them after
manual GUI changes, run `chezmoi execute-template < run_onchange_after_rex.sh.tmpl | sh`
from this directory. The regular window uses vertical tabs. Quick Terminal
is a separate floating window.

Use `client.visibility.toggle` for the workspace with tabs or
`client.quick_terminal.toggle` for the single floating tab. Pin, size and
auto-hide only affect the floating tab. Navigation sends keys to the shell.

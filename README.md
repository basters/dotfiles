# macOS dotfiles

Install Homebrew and chezmoi. From the chezmoi source directory run
`brew bundle install --file=dot_Brewfile` before applying the templates.

Merge these tables into `~/.config/chezmoi/chezmoi.toml`. Keep your Git
identity and machine-specific choices in that local file.

```toml
[data.git]
name = "Your Name"
email = "you@example.org"

[data.terminal]
shell = ""
global_key = "alt+space"
font_name = "JetBrains Mono"
font_size = 13
appearance = "light"
pin = "top"
height = 70
width = 100
auto_hide = true

[data.warp]
vertical_tabs = true
ai_enabled = false

[data.rex]
global_action = "client.quick_terminal.toggle"
sidebar = "left"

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
Shared defaults live in `.chezmoidata.toml`. Override individual fields in
the local config. Warp merges the preferences in `.chezmoitemplates/warp`
into settings.toml, preserving other values including execution profiles.
The TOML serializer rewrites formatting and drops comments. The AI switch
controls the master setting. Individual suggestions remain disabled.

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

## Development tools

After applying the files, run `mise install node go python pnpm` from your
home directory. Open a new Fish session to activate the tools. The global
versions are in `dot_config/mise/config.toml`. Project configs can override
them. Check the effective sources with `mise ls --current`.

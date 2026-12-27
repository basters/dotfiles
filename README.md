# macOS dotfiles

## Set up a Mac

With Homebrew installed, run the following commands. Use a GitHub account
that can read the repository. During initialization, enter your Git name
and email. They stay in the local chezmoi configuration.

```sh
brew install chezmoi
chezmoi init https://github.com/basters/dotfiles.git
brew bundle install --file="$(chezmoi source-path)/dot_Brewfile"
chezmoi diff
chezmoi apply
```

If the source is already cloned, run `chezmoi init` without the URL.
The template keeps existing local settings on subsequent runs.

## Optional local overrides

Edit `~/.config/chezmoi/chezmoi.toml` to override only the values you need.
The following example shows the defaults.

```toml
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

### Project versions and optional Ruby

Fish loads mise automatically. If you also use Zsh, add
`eval "$(mise activate zsh)"` to your local `~/.zshrc` after Homebrew
is on PATH. This repository does not manage that file.

Keep Ruby out of the global tool list. In a project with an existing
`.tool-versions` or `mise.toml`, check `mise ls --current` and run
`mise install ruby` to install the requested Ruby version. Use
`mise install node` for projects pinned to an older Node release.
Neither command changes the project configuration.

For a one-off Ruby command, use `mise exec ruby@latest -- ruby -v`.
This installs Ruby if needed without adding it to the global config.

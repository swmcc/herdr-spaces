# 🏷️ herdr-spaces

**An icon beside every Space in the herdr sidebar, a fuzzy finder to warp between them, and bookmarks for the ones I live in.**

A [herdr](https://herdr.dev) plugin for getting around your Spaces. It puts a
[Nerd Font](https://www.nerdfonts.com) icon in front of each Space's name, picked from the
project's files or by you. **Warp** finds a Space by name and jumps to it, and **bookmarks**
put your favourite Spaces two keys away.

<img src="docs/demo.gif" alt="Demo: the sidebar shows an icon for each Space; warp finds Pulse API by typing pul; ctrl-b bookmarks Acme Shop and Notes; prefix+a then a number jumps between them">

## What you get

- **An icon from the project itself.** Ruby, Elixir, Go, Rust, Python, PHP, Java, Swift,
  TypeScript, Node, Zig, .NET and Obsidian vaults, picked from files like `Gemfile`, `go.mod`
  and `package.json`. Anything else gets a folder.
- **Your own icons where you want them.** One line per Space in `icons.conf`, with globs, so
  `herdr-*` can cover all your plugins at once.
- **Survives restarts.** herdr forgets display metadata when its server restarts. The plugin
  sets the icons again on startup, and whenever a Space is created or renamed.
- **Warp to any Space.** A fuzzy finder over your Spaces, and only your Spaces: no rows for
  every shell pane.
- **Bookmarks, Harpoon-style.** `ctrl-b` in warp bookmarks a Space, up to nine. Then the
  bookmarks popup and a number take you straight there.
- **Names stay yours.** Icons are display-only metadata. Your Space names, and anything that
  scripts against them, are untouched.

In a real sidebar, with icons picked by hand:

<img src="docs/spaces.png" alt="The herdr sidebar with an icon beside each Space: a house for swm.cc, a TV for whatisonthe.tv, a gem for a Rails app, a flower, a knife and fork, a person, a bookmark and a notebook" width="300">

## Install

You need:

- [herdr](https://herdr.dev) 0.9.1 or later, on macOS or Linux
- a [Nerd Font](https://www.nerdfonts.com) (v3) in your terminal
- [jq](https://jqlang.org)
- [fzf](https://github.com/junegunn/fzf), for warp

Install it from GitHub:

```sh
herdr plugin install swmcc/herdr-spaces
```

or link a checkout:

```sh
git clone https://github.com/swmcc/herdr-spaces ~/Code/herdr-spaces
cd ~/Code/herdr-spaces && make link
```

Then tell the sidebar to show the icon. Add this to `~/.config/herdr/config.toml` and run
`herdr server reload-config`:

```toml
[ui.sidebar.spaces]
rows = [
  ["state_icon", "$label"],
  ["branch", "git_status"],
]
```

`$label` is the icon and the Space's name together. A plugin can't change your config, so
this step is yours. Your Spaces will show the icons straight away; there's no need to restart
herdr.

## Warp and bookmarks

Two popups for getting around your Spaces, as plugin actions you can bind to keys.

- **Warp** (`Spaces: warp to a Space`) lists your Spaces, and only your Spaces, with
  their icons and agent state. Type to filter by name, Enter to jump. It needs
  [fzf](https://github.com/junegunn/fzf).
- **Bookmarks** (`Spaces: bookmarks`). Press `ctrl-b` on a Space in warp to bookmark it,
  up to nine; it shows a pin and its number there. Open the bookmarks and press the number to
  jump. `x` and then a number removes one. Bookmarks are kept by Space name, so they survive
  a restart.

Bind them in `config.toml`:

```toml
[[keys.command]]
key = "prefix+space"
type = "plugin_action"
command = "swmcc.spaces.warp"
description = "warp to a Space"

[[keys.command]]
key = "prefix+a"
type = "plugin_action"
command = "swmcc.spaces.bookmarks"
description = "jump to a bookmarked Space"
```

## Your own icons

Run the **Spaces: edit my icons** action. It opens `icons.conf` in `$EDITOR` in a popup,
starting from [`icons.example.conf`](icons.example.conf), and sets the icons when you close it.
The file lives in the plugin's config directory (`herdr plugin config-dir swmcc.spaces`).

One `<glob> <icon>` per line, matched against the Space's directory name and then its label.
The first line that matches wins; anything after the icon is ignored, so you can leave a note:

```text
swm.cc        󰋜   # home
whatisonthe*  󰟴   # television
herdr-*       󰚥   # all my herdr plugins
```

Find icons on the [Nerd Fonts cheat sheet](https://www.nerdfonts.com/cheat-sheet) and paste
the icon itself. If you edit the file some other way, run **Spaces: refresh icons** after.

## How it works

`bin/space-icons` lists your Spaces, finds each one's directory from its first pane, picks an
icon and reports it with `herdr workspace report-metadata` as the `label` token. It's one
short shell script; read it before you install, as with any plugin.

A Space's directory is wherever its first pane is right now, so if you `cd` that pane into
another project, the icon follows on the next refresh.

## Development

```sh
make link      # link this checkout into herdr
make refresh   # set the icons now
make lint      # shellcheck
```

## Licence

MIT. See [LICENSE](LICENSE).

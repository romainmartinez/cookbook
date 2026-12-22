# Rex

## App settings

Not covered by `init.lua`, so reapply these by hand on a new machine (`defaults read com.superlogical.rex` shows the current values):

- Theme: custom TokyoNight Storm (dark) and TokyoNight Day (light), interface style follows the theme
- Font: JetBrainsMono Nerd Font Mono, 14pt, no font smoothing, cell height +20%
- Option key acts as Alt
- Smooth scrolling on
- Animation style: natural
- Padding: x 2, y 0, padding color extends the background
- Cursor: block, `warp` cursor shader on
- Copy on select on
- Terminal notifications on (needed for the OSC 9 banners below)
- Program activity, done: notification on, `success` sound, Dock badge, shown in tabs. These system notifications only fire while Rex is in the background. OSC 9 banners show even in front: `fish/base.fish` for slow commands, `pi/extensions/rom-rex-notifications` for Pi done, error and blocked
- Tabs: vertical, program status shown in tabs, tab icons never colored, icon count 3, don't fill available space
- Sidebar: left, width 167, activity hidden
- Panes: comfortable density, headers hidden, active border hidden, inactive panes fade (both), tinted with the program background
- Hidden chrome buttons: activity, command palette, new tab
- Hidden pane buttons: all (close, float, minimize, split down, split right, zoom)
- App icon: Dock only
- Remote Control on (needed by the `rex` CLI)
- Developer mode on, update channel `snapshot`
- Experiment: new quick switcher on

## Modules

- `jump.lua`: `jump_to` focuses a block for `lazygit/edit.sh` and `yazi-to-nvim.sh`.
- `nvim.lua`: finds the session's nvim and defines the palette actions **GitHub Pull Requests in Neovim** and **GitHub Issues in Neovim**, which open the snacks `gh` pickers in it and focus it.
- `floats.lua`: the lazygit (`ctrl+g`) and yazi (`ctrl+e`) floats. `lazygit.sh` uses half screen mode at ≤84 columns (iPhone) so the keyboard doesn't squash panels.

## nvim hand-off

The floats get the session's nvim from `nvim.lua`; `lazygit/edit.sh` and `yazi-to-nvim.sh` open files in it and focus it with `jump_to`. The socket path `~/.cache/rex-nvim/<block>.sock` must match the lazyvim repo's `lua/config/options.lua`.

## TODO

- [ ] Local use on Omarchy: Rex has no Linux client, so check web access
- [ ] Project layout action (nvim + shell + agent) with `rex.layout`
- [ ] `rex.host` in `init.lua` for the Omarchy server

# Tokyo Night · Hyprland setup

Everything below is themed with the **Tokyo Night (Night)** palette:
`#1a1b26` background, `#c0caf5` foreground, `#7aa2f7` blue, `#bb9af7` purple,
`#7dcfff` cyan, `#f7768e` red, `#9ece6a` green, `#e0af68` yellow.

## Files

| File | Purpose |
| --- | --- |
| `~/.config/hypr/hyprland.lua` | Hyprland look, animations, gaps, rules, keybinds, autostart |
| `~/.config/hypr/hyprpaper.conf` | Wallpaper (`~/Pictures/wallpapers/tokyo-night.png`) |
| `~/.config/hypr/hyprlock.conf` | Lock screen: blurred wallpaper, clock, date, password field |
| `~/.config/hypr/hypridle.conf` | Lock after 5 min, panel off at 5.5 min, suspend at 30 min |
| `~/.config/kitty/kitty.conf` | Kitty colors, JetBrainsMono Nerd Font, 94% opacity, powerline tabs |
| `~/.config/waybar/config.jsonc` + `style.css` | Floating Tokyo Night bar |
| `~/.config/wofi/config` + `style.css` | Launcher styled as a floating card |
| `~/.config/mako/config` | Tokyo Night notifications |
| `~/.config/gtk-3.0/`, `~/.config/gtk-4.0/` | Dark GTK baseline + blue accent |

## Keybinds

| Keys | Action |
| --- | --- |
| `SUPER + Return` | Terminal (kitty) |
| `SUPER + Q` | Close window |
| `SUPER + SHIFT + E` | File browser (kitty in `$HOME`; no GUI file manager installed) |
| `SUPER + W` | Stack layout (master: one main + stack of others) |
| `SUPER + SHIFT + W` | Back to split layout (dwindle) |
| `SUPER + E` | Tabbed container (group the active window) |
| `SUPER + TAB` / `SUPER + SHIFT + TAB` | Next / previous tab in a group |
| `SUPER + P` | Wofi launcher |
| `SUPER + V` | Toggle floating |
| `SUPER + R` | Toggle pseudo-tile |
| `SUPER + J` | Toggle split (dwindle) |
| `SUPER + F` | Fullscreen |
| `SUPER + G` | Toggle group |
| `SUPER + h/j/k/l` | Focus left/down/up/right |
| `SUPER + 1…0` | Switch workspace |
| `SUPER + SHIFT + 1…0` | Move window to workspace |
| `SUPER + S` | Toggle scratchpad (`special:magic`) |
| `SUPER + SHIFT + S` | Move window to scratchpad |
| `SUPER + ALT + L` | Lock screen (`hyprlock`) |
| `SUPER + ALT + R` | Reload Hyprland |
| `PRINT` | Region screenshot → clipboard (`grim` + `slurp`) |
| `SUPER + PRINT` | Full screenshot → `~/Pictures/Screenshots/` |
| `SUPER + mouse drag` | Move window |
| `SUPER + right drag` | Resize window |

## Autostart

On Hyprland start it launches kitty, the audio supervisor, Waybar, hyprpaper,
hypridle and mako. Each command is guarded so it will not spawn duplicates if a
service is already running.

## Audio

PipeWire, WirePlumber and pipewire-pulse are managed by
`~/.config/hypr/scripts/audio.sh`. It starts them in dependency order and
re-checks every 5 seconds, restarting whichever component died. This matters
because if PipeWire disappears, Chromium's audio service falls back to raw ALSA,
locks `/dev/snd/pcmC0D0p`, and WirePlumber can then only offer "Dummy Output".

- Volume keys and the Waybar speaker icon drive `@DEFAULT_AUDIO_SINK@` via `wpctl`.
- `SUPER + SHIFT + A` restarts the whole audio stack (useful if sound stops).
- The real sink is `alsa_output.pci-0000_00_1f.3.analog-stereo` (ALC257 analog).
- Log: `/tmp/opencode/audio-watchdog.log`.

If "Dummy Output" ever returns, check whether some app is holding the ALSA
device, then press `SUPER + SHIFT + A` to rebuild the stack.


## Shell

`bash` is kept as the login shell for compatibility, but it is now a modern
interactive environment:

- **Starship** (`~/.local/bin/starship`) with a Tokyo Night prompt in
  `~/.config/starship.toml` — rounded frame, folder icon, git branch/status,
  language versions, command duration and a right-aligned clock.
- **bash-completion** installed under `~/.local/share/bash-completion`.
- **fzf** (`~/.local/bin/fzf`) with Tokyo Night colours:
  `Ctrl+R` fuzzy history, `Ctrl+T` fuzzy file picker, `Alt+C` fuzzy `cd`.
- Tokyo Night `LS_COLORS`, colourised `less`/`man`, smart history
  (`ignoreboth:erasedups`, shared across tabs), `autocd`, `cdspell`, `globstar`.
- Handy aliases (`ll`, `la`, `lt`, `..`, `vol`, `audio`, …) and functions
  (`mkcd`, `up`, `extract`).

Restart kitty or run `reload` to pick it up in an existing window.
To revert, copy the files back from `~/.config-backup-shell-20261113-194028/`.

## Cursor

The pointer uses **Bibata-Modern-TokyoNight**, installed to
`~/.local/share/icons/Bibata-Modern-TokyoNight` (no root needed).

- Hyprland: `XCURSOR_THEME` / `HYPRCURSOR_THEME` in `hyprland.lua`, applied with
  `hyprctl setcursor Bibata-Modern-TokyoNight 24` on startup.
- GTK 3/4: `gtk-cursor-theme-name` in `~/.config/gtk-*/settings.ini`.
- XWayland: `~/.icons/default/index.theme` inherits the same theme.
- hyprlock inherits the theme from the Hyprland session, so the lock screen
  matches too.

## Window layouts

Hyprland has no literal i3 "tabbed" layout, so the keybinds use its native
equivalents:

- `SUPER + W` switches to the **master/stack** layout.
- `SUPER + E` groups the active window (Hyprland's i3-style tabbed container).
  New windows opened while a group is focused join the group automatically;
  `SUPER + TAB` cycles the tabs.
- `SUPER + SHIFT + W` returns to the normal **dwindle/split** layout.

The group bar is themed with Tokyo Night colours in the `group` section of
`~/.config/hypr/hyprland.lua`.

## Optional Void packages

These were not installed because `sudo` needs a password, so some extras are
still missing:

```sh
sudo xbps-install -S brightnessctl cliphist pavucontrol polkit-gnome
```

- `brightnessctl` enables the brightness media keys (already guarded in the config).
- `polkit-gnome` provides a graphical authentication agent for GUI apps.
- `pavucontrol` is optional; the bar's volume click already uses `wpctl`.

## Wallpaper

`~/Pictures/wallpapers/tokyo-night.png` — neon Tokyo alley illustration,
sourced from the `sepia04/wallpapers` collection (illustration by Sayybi).
Extra options are in `~/Pictures/wallpapers/alternates/`.

To change it, edit the two `path =` lines in
`~/.config/hypr/hyprpaper.conf`, then run:

```sh
pkill hyprpaper; hyprpaper &
```

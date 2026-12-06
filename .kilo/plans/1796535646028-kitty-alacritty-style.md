# Plan: Restructure kitty config to match alacritty style

## Goal
Restructure `kitty/.config/kitty/` so kitty's config is modular and mirrors alacritty's split-file pattern (theme + fonts + window + keybinds imported from a central conf), with theme files ported from alacritty's 8 themes into kitty format.

## Affected files
- `kitty/.config/kitty/kitty.conf` — central file, `include` the modules (rewrite)
- `kitty/.config/kitty/theme.conf` (NEW) — active theme, `include` one theme file
- `kitty/.config/kitty/fonts.conf` (NEW) — font family/size/rendering
- `kitty/.config/kitty/window.conf` (NEW) — opacity/blur/padding/decorations/startup
- `kitty/.config/kitty/keybinds.conf` (NEW) — mouse/keybindings/cursor
- `kitty/.config/kitty/themes/*.conf` (NEW) — 8 themes ported from alacritty
- `kitty/.config/kitty/current-theme.conf` — keep as-is (active theme source of truth)
- `kitty/.config/kitty/kitty.conf.bak` — leave untouched

## Decisions (approved by user)
- Font: keep kitty's current `Annotation Mono` / `IosevkaRakesh Nerd Font` at `10.0` (do NOT switch to alacritty's Google Sans Code).
- Opacity: keep `0.96` (do not align to alacritty's 0.90).
- Startup mode: keep `fullscreen` (do not switch to Maximized).
- Split into modules: yes.

## Design details
`kitty.conf` will import in this order:
```
include theme.conf        # active theme (currently One Dark Pro)
include fonts.conf
include window.conf
include keybinds.conf
```
`theme.conf` will `include themes/one-dark-pro.conf` (active). The other 7 themes will exist as `themes/*.conf` for manual switching by editing `theme.conf`.

Theme files will be ported from alacritty's `themes/*.toml` (same hex colors), using kitty syntax:
```
background #282c34
foreground #abb2bf
cursor ...
color0 #282c34 ... color15 #ffffff
```

## Risks
- Kitty does not support alacritty's multi-import array; theme switching requires editing `theme.conf` include line (documented in plan).
- Font names must exist on the system; keeping current fonts avoids breakage.

## Validation
- `kitty --debug-config-parse` (or `kitty +kitten themes --list` if available) to confirm config parses.
- Confirm `kitty.conf` includes resolve without "unknown option" errors.

## Open questions
None.

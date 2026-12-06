# Plan: Consolidate to one `hyprland/` folder + fix Lua config for new Hyprland (Fedora)

## Goal
- End with exactly **one** repo folder: `hyprland/` (deployed via `ln -s ~/dotfiles/hyprland/.config/hypr ~/.config/hypr`).
- That single folder contains the **Lua** config (`hyprland.lua` + `modules/*.lua`) that actually works on Hyprland 0.55+ (current 0.57.x) on Fedora.
- Remove the legacy `.conf` (hyprlang) config and the duplicate `hyprland-lua/` folder.

## Context / decisions
- There is **no `hyprland-lua` package**. Lua config is built into `hyprland` 0.55+. On Fedora install/upgrade `hyprland` (repo/COPR); ignore `hyprland-lua` as a package name.
- Two repo folders both target `~/.config/hypr`: `hyprland/` (old `.conf`) and `hyprland-lua/` (new `.lua`). Keep the name `hyprland/`, fold the Lua files into it, delete `hyprland-lua/`.
- Keep the modular layout (`modules/*.lua`) and keep UWSM usage as-is.
- The current `hyprland-lua/` modules call several APIs that **do not exist** or use the **wrong shape** vs the official example. These are the real "what to change" items.

## Folder consolidation
1. Copy `hyprland-lua/.config/hypr/hyprland.lua` → `hyprland/.config/hypr/hyprland.lua`.
2. Copy `hyprland-lua/.config/hypr/modules/*.lua` → `hyprland/.config/hypr/modules/` (add the `.lua` files; `permissions.conf` has no Lua equivalent and is dropped).
3. Delete old `hyprland/.config/hypr/hyprland.conf` and all `hyprland/.config/hypr/modules/*.conf`.
4. Delete the entire `hyprland-lua/` folder.
5. Keep `hyprland/.config/hypr/{hypridle,hyprlock,hyprpaper,hyprsunset}.conf`, `xdph.conf`, and `scripts/screenshot.sh` (these stay `.conf`; only the main config is Lua).
6. Update `hyprland/README.md`: remove "tailored for Arch", change deployment target to `hyprland/`, note Fedora + Lua (0.55+), drop the separate `hyprland-lua` mention.

## Per-file Lua fixes (match official `hl.*` API)

### `modules/monitor.lua` — WRONG API
Replace `hl.config({ monitor = { "...", "..." } })` with `hl.monitor()` calls:
```lua
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@144", position = "auto", scale = "1" })
hl.monitor({ output = "eDP-1", disabled = true })
```

### `modules/env.lua` — WRONG shape
`hl.env` takes two args, not a table:
```lua
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("GTK_THEME", "Adwaita:dark")
```

### `modules/autostart.lua` — WRONG API (`hl.exec_once` does not exist)
Use the start event + `hl.exec_cmd`:
```lua
hl.on("hyprland.start", function()
  hl.exec_cmd("uwsm app -- waybar")
  hl.exec_cmd("uwsm app -- hyprsunset")
  hl.exec_cmd("uwsm app -- wl-paste --type text --watch cliphist store")
  hl.exec_cmd("uwsm app -- wl-paste --type image --watch cliphist store")
  hl.exec_cmd("uwsm app -- swayosd-server")
  hl.exec_cmd("uwsm app -- hyprpaper")
  hl.exec_cmd("uwsm app -- mako")
  hl.exec_cmd('notify-send "Hyprland (UWSM)" "Session initialized successfully"')
end)
```

### `modules/animations.lua` — WRONG API (old hyprlang arrays)
Replace `hl.config({ animations = { bezier = {...}, animation = {...} } })` with `hl.curve()` + `hl.animation()`:
```lua
hl.curve("easeOutQuint", { type = "bezier", points = { {0.23,1}, {0.32,1} } })
hl.curve("fluent_out",   { type = "bezier", points = { {0.1,1},  {0,1}     } })
hl.animation({ leaf = "windows",    enabled = true, speed = 3, bezier = "easeOutQuint", style = "popin 80%" })
hl.animation({ leaf = "windowsIn",  enabled = true, speed = 3, bezier = "easeOutQuint", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "easeOutQuint", style = "popin 80%" })
hl.animation({ leaf = "fade",       enabled = true, speed = 3, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "fluent_out",   style = "slide" })
hl.animation({ leaf = "border",     enabled = true, speed = 3, bezier = "default" })
hl.animation({ leaf = "borderangle",enabled = false, speed = 10, bezier = "default" })
```

### `modules/input.lua` — WRONG API for gesture/device
Remove `gesture` and `device` from `hl.config`; use dedicated calls:
```lua
hl.config({ input = { kb_layout = "us", follow_mouse = 0, sensitivity = 0,
                      touchpad = { natural_scroll = false } },
            cursor = { no_hardware_cursors = true } })
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.device({ name = "epic-mouse-v1", sensitivity = -0.5 })
```

### `modules/decoration.lua` — use nested `col` form (safer)
Change flat dotted border keys to the documented nested form:
```lua
general = {
  ...,
  col = {
    active_border   = { colors = {"rgba(61afefee)","rgba(c678ddee)"}, angle = 45 },
    inactive_border = "rgba(3e445266)",
  },
}
```
(Optional) `shadow.color = 0xee1a1a1a` to match example; string form usually still accepted.

### `modules/keybinds.lua` — several WRONG dispatchers
- Focus directions must be full words: `"l"/"r"/"u"/"d"` → `"left"/"right"/"up"/"down"`.
- Workspace focus: `hl.dsp.workspace.focus(i)` → `hl.dsp.focus({ workspace = i })`.
- Mouse move bind: `hl.dsp.window.move({})` → `hl.dsp.window.drag()` (keep `{ mouse = true }`).
- `hl.dsp.workspace.toggle_special("magic")` is correct — leave it.
- `hl.dsp.window.move({ workspace = i })` and `{ workspace = "special:magic" }` are correct — leave them.

### `modules/windowrules.lua` — WRONG value types
- `move = { 20, "monitor_h-120" }` → `move = "20 monitor_h-120"`.
- `size = { 622, 652 }` → `size = "622x652"`.
- `match = { class = "", title = "" }` → `class = "^$", title = "^$"` (empty string matches everything).

### `modules/programs.lua`, `layouts.lua`, `misc.lua`
- No API errors. Leave as-is.

## Out of scope
- No changes outside `hyprland/` (other than deleting `hyprland-lua/`).
- No package installation, no symlink changes, no `hyprctl` calls (user applies manually).

## Validation (user runs after applying)
1. `Hyprland --version` → confirm 0.55+ (0.57.x).
2. Reload: `hyprctl reload` — check for Lua errors in `hyprctl systemlog` / journal.
3. Confirm monitors, gaps, animations, keybinds, window rules behave.
4. Fix any remaining per-key errors reported by the loader.

## Note
This plan only describes changes. Switch to an implementation-capable agent to edit/delete the files (plan mode cannot mutate source).
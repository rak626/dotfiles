# Change Alacritty font to Google Sans Code

## Context
- Alacritty config is symlinked: `~/.config/alacritty` -> `~/dotfiles/alacritty/.config/alacritty`.
- `alacritty.toml` imports `fonts.toml`, which holds all font settings.
- Current font in `fonts.toml` is `JetBrains Mono` (size 16) across all four variants.
- Target font is already installed: `~/.local/share/fonts/GoogleSans/GoogleSansCode-VariableFont_wght.ttf` and `GoogleSansCode-Italic-VariableFont_wght.ttf`. Fontconfig family name is expected to be `Google Sans Code`.

## Change (single file)
File: `alacritty/.config/alacritty/fonts.toml`

Replace the `family` value `"JetBrains Mono"` with `"Google Sans Code"` in all four blocks:
- `[font.normal]`
- `[font.bold]`
- `[font.italic]`
- `[font.bold_italic]`

Keep everything else unchanged (`size = 16`, `offset`, and `style = "Regular"`).

## Risks / notes
- The family string must match the fontconfig name. If the font does not apply after reload, verify with `fc-match "Google Sans Code"` and adjust the string to the reported family.
- Variable font: keeping `style = "Regular"` is fine; no weight axis config is required for the basic swap.

## Validation
1. Reload Alacritty config (`Ctrl+Shift+F5`) or open a new Alacritty window.
2. Confirm text renders in Google Sans Code (visually distinct from JetBrains Mono).
3. If unchanged, run `fc-match "Google Sans Code"` to confirm the exact family name and update `fonts.toml` accordingly.

## Out of scope
- No changes to size, offset, themes, keybinds, or other config files.
- No font installation (already present).

## Implementation note
This requires editing a source file; switch to an implementation-capable agent to apply the change.
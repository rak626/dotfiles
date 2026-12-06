# Plan: Change Alacritty font to Zed Mono

## Goal
Change the Alacritty terminal font family from "Annotation Mono" to "Zed Mono".

## Affected files
- `alacritty/.config/alacritty/fonts.toml` — defines `[font]`, `[font.normal]`, `[font.bold]`, `[font.italic]`, `[font.bold_italic]`, all currently using `family = "Annotation Mono"`.

## Context / findings
- `alacritty.toml` imports `~/.config/alacritty/fonts.toml` (line 10), so editing `fonts.toml` is sufficient.
- The Zed Mono font is installed on the system at `~/.local/share/fonts/ZedMono`, so the family name `Zed Mono` should resolve via fontconfig.
- Note: the Zed editor config (`zed/.config/zed/settings.json`) still uses "Annotation Mono" and is intentionally left out of scope per the user's request (Alacritty only).

## Changes
In `alacritty/.config/alacritty/fonts.toml`, replace `family = "Annotation Mono"` with `family = "Zed Mono"` in all four font sections (normal, bold, italic, bold_italic). Keep `style = "Regular"` and `size = 13.5` unchanged.

## Rollback
Revert the edit to `fonts.toml` to restore "Annotation Mono".

## Validation
- Open `fonts.toml` and confirm all four `family` entries read `family = "Zed Mono"`.
- Restart Alacritty and confirm the terminal renders with Zed Mono (falls back to default if font not found).
- Optionally run `fc-list | grep -i "zed mono"` to confirm the font is visible to fontconfig (already confirmed present at `~/.local/share/fonts/ZedMono`).

## Open questions
None.

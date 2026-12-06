# Plan: Change Alacritty font to JetBrains Mono

## Goal
Verify the correct JetBrains Mono font family name installed on the system and apply it to Alacritty's `fonts.toml`.

## Affected files
- `alacritty/.config/alacritty/fonts.toml` — defines `[font]`, `[font.normal]`, `[font.bold]`, `[font.italic]`, `[font.bold_italic]`, currently all set to `family = "JetBrainsMono Nerd Font"` (applied by previous agent).

## Context / findings
- `alacritty.toml` imports `~/.config/alacritty/fonts.toml` (line 10), so editing `fonts.toml` is sufficient.
- Previous agent already replaced `ZedMono Nerd Font Mono` with `JetBrainsMono Nerd Font` in all four font sections.
- The correct family name depends on what is installed:
  - Regular JetBrains Mono: `JetBrains Mono`
  - Nerd Font patched: `JetBrainsMono Nerd Font` (no space between JetBrains and Mono)
- Could not run `fc-list` to verify installed fonts due to shell permission restrictions; verification step deferred to implementation agent.

## Changes
1. Run `fc-list | grep -i "jetbrains"` to confirm the exact installed family name(s).
2. Based on output, set `family = "<correct name>"` in all four sections of `fonts.toml`:
   - `[font.normal]`
   - `[font.bold]`
   - `[font.italic]`
   - `[font.bold_italic]`
3. Keep `style = "Regular"` and `size = 16` unchanged.

## Rollback
Revert `fonts.toml` to restore the previous family name (`JetBrainsMono Nerd Font` or earlier `ZedMono Nerd Font Mono`). A `.bak` exists at `alacritty/.config/alacritty/alacritty.toml.bak`.

## Validation
- Open `fonts.toml` and confirm all four `family` entries match the verified installed name.
- Restart Alacritty and confirm the terminal renders with JetBrains Mono.
- Optionally run `fc-list | grep -i "jetbrains"` to confirm the font is visible to fontconfig.

## Open questions
- Whether the user wants the Nerd Font variant (`JetBrainsMono Nerd Font`, currently applied) or the regular variant (`JetBrains Mono`). Recommend keeping the Nerd Font variant for icon/glyph support, consistent with the prior `ZedMono Nerd Font Mono` setup.

# Change Alacritty Font to JetBrains Mono

## Goal
Update Alacritty terminal font from "Google Sans Code" to "JetBrains Mono" in the dotfiles configuration.

## Current State
- Font configuration located at: `alacritty/.config/alacritty/fonts.toml`
- Currently uses "Google Sans Code" for all font variants (normal, bold, italic, bold_italic)
- All variants use "Regular" style

## Changes Required
Edit `alacritty/.config/alacritty/fonts.toml` to use "JetBrains Mono" with appropriate styles:
- normal: family = "JetBrains Mono", style = "Regular"
- bold: family = "JetBrains Mono", style = "Bold"
- italic: family = "JetBrains Mono", style = "Italic"
- bold_italic: family = "JetBrains Mono", style = "Bold Italic"

## Validation
- Verify font is installed: `fc-list | grep -i jetbrains`
- Test Alacritty launches with new font
- Check font rendering looks correct

## Prerequisites
- JetBrains Mono font must be installed on the system
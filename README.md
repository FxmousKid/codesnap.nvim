# Fork of CodeSnap.nvim

This minimal fork keeps just the code from [mistricky/codesnap.nvim](https://github.com/mistricky/codesnap.nvim) (v2), plus:

- Tabs render at the buffer's `tabstop` (column-aware), or at `tab_size` if set in `setup()`.
- The generator built from this checkout (`lua/generator.so`) is preferred over the upstream download.
  Build it with `CC=clang make build_generator` (macOS builds are ad-hoc codesigned).
- v1 flat options (`has_line_number`, `has_breadcrumbs`, `watermark`, `watermark_font_family`,
  `code_font_family`, `bg_theme`, `bg_color`, `mac_window_bar`) are translated to the v2 schema.
- `:CodeSnapSave` without an argument saves to `save_path` (default `~/Pictures`) with a generated name.
- `JetBrainsMono Nerd Font` is bundled in `assets/fonts` and loaded by default.

# Fork of CodeSnap.nvim

This minimal fork keeps just the code from [mistricky/codesnap.nvim](https://github.com/mistricky/codesnap.nvim) (v2), plus:

- Tabs render at the buffer's `tabstop` (column-aware), so each filetype's own tab width
  carries over; `tab_size` in `setup()` forces one width everywhere.
- The generator built from this checkout (`lua/generator.so`) is preferred over the upstream download.
  Build it with `CC=clang make build_generator` (macOS builds are ad-hoc codesigned).
- `:CodeSnapSave` without an argument saves to `save_path` (default `~/Pictures`) with a generated name.
- `JetBrainsMono Nerd Font` is bundled in `assets/fonts` and loaded by default.

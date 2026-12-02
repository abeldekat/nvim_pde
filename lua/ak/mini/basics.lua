-- Common configuration presets. Example usage:
-- - `<C-s>` in Insert mode - save and go to Normal mode
-- - `go` / `gO` - insert empty line before/after in Normal mode
-- - `gy` / `gp` - copy / paste from system clipboard
-- - `\` + key - toggle common options. Like `\h` toggles highlighting search.
-- - `<C-hjkl>` (four combos) - navigate between windows.
-- - `<M-hjkl>` in Insert/Command mode - navigate in that mode.
--
require('mini.basics').setup({
  options = { basic = false },
  mappings = {
    -- Create `<C-hjkl>` mappings for window navigation.
    -- Using kanata, the "control" is on "j". Thus ctrl-w is easy to type.
    -- When navigating windows, ctrl-w{w/p} is most useful.
    windows = false,
    -- Create `<M-hjkl>` mappings for navigation in Insert and Command modes
    move_with_alt = true,
    -- Make */# not move cursor and better integrated n/N
    search = true,
  },
})

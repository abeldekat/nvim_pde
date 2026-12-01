---@diagnostic disable: undefined-global
-- A simple toggle terminal, caching a single terminal buffer
--
-- - Only splits vertically and horizontally, guessing and caching the
--   current direction when toggled off. Thus, change direction using CTRL_W-{J/K}.
-- - When its window displays another buffer, the next toggle will always be "on".
-- - In Neovim, in terminal mode, a terminal can be closed with ctrl-d("exit").
--   Its buffer and if possible its window will be closed. Here, the cached buffer
--   will be replaced when toggle is closed with ctrl-d("exit").

local state = { toggle = { win = -1, buf = -1 }, direction = 'vertical ' }

local edit_alternative = function()
  local ok, _ = pcall(vim.cmd.edit, '#')
  if not ok then
    ok, _ = pcall(MiniStarter.open)
  end
  if not ok then vim.cmd('enew') end
end

local is_on = function()
  local t = state.toggle
  -- Toggle is only considered "on" if its window still displays its buffer
  return vim.api.nvim_win_is_valid(t.win) and vim.api.nvim_win_get_buf(t.win) == t.buf
end

local toggle_off = function()
  if vim.fn.winnr('$') > 1 then
    -- Guess and remember current direction if there is at least one split
    local info = vim.fn.getwininfo(state.toggle.win)
    state.direction = info[1].width == vim.o.columns and 'horizontal ' or 'vertical '
  end
  -- Close window and hide buffer
  vim.api.nvim_win_hide(state.toggle.win)
end

local toggle_on = function()
  local t = state.toggle

  -- Ensure unlisted scratch buffer
  if not vim.api.nvim_buf_is_valid(t.buf) then t.buf = vim.api.nvim_create_buf(false, true) end
  -- Split. Not using 'sbuffer' because it respects 'switchbuf'
  vim.cmd('botright ' .. state.direction .. 'split | buffer ' .. t.buf)
  -- Ensure terminal
  if vim.bo[t.buf].buftype ~= 'terminal' then vim.cmd.terminal() end
  -- Ensure insert mode
  vim.cmd.startinsert()

  return { win = vim.api.nvim_get_current_win(), buf = t.buf }
end

Config.toggleterm = function()
  local t = state.toggle

  -- First toggle "off" if toggle is "on" in another tabpage
  if is_on() and vim.api.nvim_win_get_tabpage(t.win) ~= vim.api.nvim_get_current_tabpage() then toggle_off() end

  -- Do toggle "on"
  if not is_on() then
    state.toggle = toggle_on()
    return
  end

  -- Do toggle "off"
  if vim.fn.winnr('$') > 1 then
    toggle_off()
    vim.cmd('wincmd p')
    return
  end

  -- Do toggle "off", but don't try to nvim_win_hide a single window
  -- Can occur when toggle is on, after "CTRL_W-o" from inside toggle window
  edit_alternative()
end

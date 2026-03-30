local M = {}

local defaults = {
  keymap = "<F3>",
}

function M.eval_at_cursor()
  local buf = vim.api.nvim_get_current_buf()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  local text = table.concat(lines, "\n")

  local offset = col
  for i = 1, row - 1 do
    offset = offset + #lines[i] + 1
  end

  local s, e, code
  for ms, mc, me in text:gmatch("(){{lua:(.-)}}()") do
    if ms - 1 <= offset and me - 1 >= offset then
      s, e, code = ms, me, mc
      break
    end
  end

  if not code then return vim.notify("No {{lua:...}} block under cursor", vim.log.levels.WARN) end

  local fn = loadstring("return " .. code) or loadstring(code)
  if not fn then return vim.notify("Invalid Lua: " .. code, vim.log.levels.ERROR) end

  local ok, val = pcall(fn)
  if not ok then return vim.notify("Eval error: " .. val, vim.log.levels.ERROR) end

  local result = text:sub(1, s - 1) .. tostring(val) .. text:sub(e)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(result, "\n"))
end

function M.setup(opts)
  opts = vim.tbl_deep_extend("force", defaults, opts or {})
  if opts.keymap then
    vim.keymap.set("n", opts.keymap, M.eval_at_cursor, { desc = "Evaluate {{lua:...}} block at cursor" })
  end
end

return M

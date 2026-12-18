vim.opt.number = true
vim.opt.termguicolors = true
vim.opt.cursorline = true

vim.opt.splitright = true
vim.opt.splitbelow = true

-- Case insensitive searching UNLESS \C or the search has capitals.
-- /foo         " case-insensitive (smartcase kicks in since "foo" is all lowercase)
-- /foo\C       " case-SENSITIVE, forced, even though "foo" is lowercase
-- /Foo         " case-sensitive automatically (smartcase sees the capital F)
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Enable global status line, i.e. single status line for all buffers
vim.o.laststatus = 3

-- disable cursor line highlighting everywhere except active buffer
-- Helps differentiate active buffer with global status line
local toggle_cursor = vim.api.nvim_create_augroup("ToggleCursorLine", { clear = true })

vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
  group = toggle_cursor,
  callback = function()
    vim.opt_local.cursorline = true
  end,
})
vim.api.nvim_create_autocmd("WinLeave", {
  group = toggle_cursor,
  callback = function()
    vim.opt_local.cursorline = false
  end,
})

-- Vim configuration

local sorbet_ok = pcall(vim.cmd.colorscheme, "sorbet")
if not sorbet_ok then
  vim.notify("Colorscheme 'sorbet' not found, falling back to default", vim.log.levels.INFO)
  vim.cmd.colorscheme("desert")  -- or "habamax", "desert", etc — any built-in
end


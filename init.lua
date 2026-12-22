require("options")
require("plugins")

-- Bottom Terminal
local term_buf = nil
local term_win = nil
local expanded = false

local function toggle_prompt_terminal()
  -- If the window is already visible, close it
  if term_win and vim.api.nvim_win_is_valid(term_win) then
    vim.api.nvim_win_close(term_win, true)
    term_win = nil
    return
  end

  -- Open a 1-line horizontal split at the very bottom
  vim.cmd("botright 1split")
  term_win = vim.api.nvim_get_current_win()
  expanded = false

  -- Reuse existing terminal buffer or start a new one
  if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
    vim.api.nvim_win_set_buf(term_win, term_buf)
  else
    vim.cmd("terminal")
    term_buf = vim.api.nvim_get_current_buf()
    vim.bo[term_buf].buflisted = false

    -- Expand the split when Enter (<CR>) is pressed in Terminal mode
    vim.keymap.set("t", "<CR>", function()
      if not expanded and term_win and vim.api.nvim_win_is_valid(term_win) then
        vim.api.nvim_win_set_height(term_win, 15)
        expanded = true
      end
      return "<CR>"
    end, { buffer = term_buf, expr = true, silent = true })
  end

  -- Keep the 1-line prompt clean (no line numbers or statusline)
  vim.wo[term_win].number = false
  vim.wo[term_win].relativenumber = false
  vim.wo[term_win].signcolumn = "no"
  vim.wo[term_win].statusline = " "

  vim.cmd("startinsert")
end

-- Terminal toggles
vim.keymap.set("n", "<leader>t", toggle_prompt_terminal, { desc = "Toggle bottom terminal line" })

vim.keymap.set("t", "<C-h>", [[<C-\><C-n><C-w>h]], { desc = "Move to left split" })
vim.keymap.set("t", "<C-j>", [[<C-\><C-n><C-w>j]], { desc = "Move to bottom split" })
vim.keymap.set("t", "<C-k>", [[<C-\><C-n><C-w>k]], { desc = "Move to top split" })
vim.keymap.set("t", "<C-l>", [[<C-\><C-n><C-w>l]], { desc = "Move to right split" })

vim.keymap.set('t', '<C-[>', [[<C-\><C-n>]], { desc = 'Exit terminal mode' })
---


















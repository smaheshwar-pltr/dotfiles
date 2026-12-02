vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename, { desc = "Rename" })

-- Match the tmux split bindings.
vim.keymap.set("n", "<C-w>\\", "<cmd>vsplit<cr>", { desc = "Vertical split" })
vim.keymap.set("n", "<C-w>-", "<cmd>split<cr>", { desc = "Horizontal split" })

local function smart_resize(dir, amount)
  if dir == "h" or dir == "l" then
    local cur = vim.fn.winnr()
    vim.cmd("wincmd l")
    local is_rightmost = vim.fn.winnr() == cur
    if not is_rightmost then
      vim.cmd("wincmd p")
    end

    -- Rightmost pane: h grows and l shrinks; other panes are reversed.
    local grow = (is_rightmost and dir == "h") or (not is_rightmost and dir == "l")
    vim.cmd("vertical resize " .. (grow and "+" or "-") .. amount)
  else
    local cur = vim.fn.winnr()
    vim.cmd("wincmd j")
    local is_bottommost = vim.fn.winnr() == cur
    if not is_bottommost then
      vim.cmd("wincmd p")
    end

    -- Bottom pane: k grows and j shrinks; other panes are reversed.
    local grow = (is_bottommost and dir == "k") or (not is_bottommost and dir == "j")
    vim.cmd("resize " .. (grow and "+" or "-") .. amount)
  end
end

-- Alacritty maps Ctrl+Shift+hjkl to ESC _ R {H,J,K,L}.
vim.keymap.set("n", "\x1b_RH", function()
  smart_resize("h", 5)
end, { desc = "Resize left" })
vim.keymap.set("n", "\x1b_RL", function()
  smart_resize("l", 5)
end, { desc = "Resize right" })
vim.keymap.set("n", "\x1b_RJ", function()
  smart_resize("j", 2)
end, { desc = "Resize down" })
vim.keymap.set("n", "\x1b_RK", function()
  smart_resize("k", 2)
end, { desc = "Resize up" })

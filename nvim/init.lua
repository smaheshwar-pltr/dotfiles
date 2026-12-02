if vim.fn.has("nvim-0.12") == 0 then
  vim.api.nvim_echo(
    { { "This configuration requires Neovim 0.12 or newer. See nvim/README.md.", "ErrorMsg" } },
    true,
    {}
  )
  return
end

local fzf_bin_dir = vim.fn.expand("~/.fzf/bin")
if vim.fn.executable(fzf_bin_dir .. "/fzf") == 1 and not (vim.env.PATH or ""):find(fzf_bin_dir, 1, true) then
  vim.env.PATH = fzf_bin_dir .. ":" .. (vim.env.PATH or "")
end

require("config.lazy")

-- bootstrap lazy.nvim, LazyVim and your plugins
local fzf_bin_dir = vim.fn.expand("~/.fzf/bin")
if vim.fn.executable(fzf_bin_dir .. "/fzf") == 1 and not (vim.env.PATH or ""):find(fzf_bin_dir, 1, true) then
  vim.env.PATH = fzf_bin_dir .. ":" .. (vim.env.PATH or "")
end

require("config.lazy")
-- require("luasnip.loaders.from_vscode").lazy_load({ paths = { "../../../snippets" } })

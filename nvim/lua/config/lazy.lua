local lock = vim.json.decode(table.concat(vim.fn.readfile(vim.fn.stdpath("config") .. "/lazy-lock.json"), "\n"))

local function bootstrap(name, repository, branch)
  local directory = vim.fn.stdpath("data") .. "/lazy/" .. name
  if not vim.uv.fs_stat(directory) then
    local commands = {
      { "git", "clone", "--filter=blob:none", "--branch=" .. branch, repository, directory },
      { "git", "-C", directory, "checkout", lock[name].commit },
    }
    for _, command in ipairs(commands) do
      local output = vim.fn.system(command)
      if vim.v.shell_error ~= 0 then
        error("Failed to bootstrap " .. name .. ":\n" .. output)
      end
    end
  end
  return directory
end

vim.opt.rtp:prepend(bootstrap("lazy.nvim", "https://github.com/folke/lazy.nvim.git", "stable"))
-- Load LazyVim's specs before lazy installs plugins, so it keeps every lockfile pin.
bootstrap("LazyVim", "https://github.com/LazyVim/LazyVim.git", "main")

require("lazy").setup({
  spec = {
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },
    { import = "lazyvim.plugins.extras.lang.clangd" },
    { import = "lazyvim.plugins.extras.lang.cmake" },
    { import = "lazyvim.plugins.extras.lang.rust" },
    { import = "plugins" },
  },
  defaults = {
    lazy = false,
    version = false, -- Plugin releases are often stale; use current commits.
  },
  install = { colorscheme = { "tokyonight", "habamax" } },
  checker = {
    enabled = true,
    notify = false,
  },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})

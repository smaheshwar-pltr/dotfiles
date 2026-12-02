return {
  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      -- The JSON parser handles comments; there is no separate jsonc parser.
      vim.treesitter.language.register("json", "jsonc")
    end,
  },
}

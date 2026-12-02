return {
  {
    "saghen/blink.cmp",
    opts = {
      sources = {
        providers = {
          snippets = {
            opts = {
              -- package.json maps both competitive-programming files to C++.
              search_paths = { vim.fn.stdpath("config") },
            },
          },
        },
      },
    },
  },
}

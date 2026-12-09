return {
  "neovim/nvim-lspconfig",
  opts = {
    inlay_hints = { enabled = false },
    ---@type lspconfig.options
    servers = {
      pyright = {},
    },
    -- you can do any additional lsp server setup here
    -- return true if you don't want this server to be setup with lspconfig
    ---@type table<string, fun(server:string, opts:_.lspconfig.options):boolean?>
    setup = {},
  },
}

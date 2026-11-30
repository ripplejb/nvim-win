-- Since we are using roslyn, we don't want omnisharp

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Disable omnisharp completely to prevent duplicate completion
        omnisharp = {
          enabled = false,
        },
        -- Disable csharp_ls if it's installed as well
        csharp_ls = {
          enabled = false,
        },
      },
    },
  },
}


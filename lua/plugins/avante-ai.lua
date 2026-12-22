return {
  {
    "yetone/avante.nvim",
    event = "VeryLazy",
    version = false,
    build = "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false",
    opts = {
      -- Set copilot-cli as your active provider
      provider = "copilot-cli",

      acp_providers = {
        ["copilot-cli"] = {
          command = "copilot",
          args = { "--acp" },
        },
        -- You can keep your Antigravity ACP setup alongside it:
        -- ["antigravity"] = {
        --   command = "agy",
        --   args = { "acp" },
        -- },
      },
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      {
        "ColinKennedy/mega.cmdparse",
        dependencies = { "ColinKennedy/mega.logging" },
      },
    },
  },
}

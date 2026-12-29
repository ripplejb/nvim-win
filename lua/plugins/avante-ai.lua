return {
  {
    "yetone/avante.nvim",
    event = "VeryLazy",
    version = false,
    build = function(plugin)
      local lua_dir = plugin.dir .. "\\lua\\"
      -- Clean up any leftover .old files from previous updates
      for _, old in ipairs(vim.fn.glob(lua_dir .. "*.dll.old", false, true)) do
        os.remove(old)
      end
      -- Rename currently loaded DLLs so PowerShell can extract the new ones
      for _, dll in ipairs(vim.fn.glob(lua_dir .. "*.dll", false, true)) do
        os.rename(dll, dll .. ".old")
      end
      vim.fn.system({
        "powershell",
        "-ExecutionPolicy",
        "Bypass",
        "-File",
        plugin.dir .. "\\Build.ps1",
        "-BuildFromSource",
        "false",
      })
    end,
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

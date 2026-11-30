return {
  "linrongbin16/gitlinker.nvim",
  cmd = "GitLink",
  opts = {}, -- Automatically runs require("gitlinker").setup()
  keys = {
    -- Normal & Visual mode: Copies the GitHub link to your clipboard
    {
      "<leader>gy",
      "<cmd>GitLink<cr>",
      mode = { "n", "v" },
      desc = "Yank Git Link",
    },
    -- Normal & Visual mode: Opens the GitHub link directly in your browser
    {
      "<leader>gY",
      "<cmd>GitLink!<cr>",
      mode = { "n", "v" },
      desc = "Open Git Link in Browser",
    },
  },
}

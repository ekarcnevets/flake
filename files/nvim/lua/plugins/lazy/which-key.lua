return {
  "which-key.nvim",
  event = "DeferredUIEnter",
  after = function()
    local wk = require("which-key")
    wk.setup({
      preset = "helix",
      delay = 300,
    })
    wk.add({
      { "<leader>b", group = "Buffer" },
      { "<leader>c", group = "Code" },
      { "<leader>f", group = "Find" },
      { "<leader>g", group = "Git" },
      { "<leader>h", group = "Hunk", mode = { "n", "v" } },
      { "<leader>s", group = "Search" },
      { "<leader>t", group = "Tab" },
      { "gr", group = "LSP" },
      { "gs", group = "Surround" },
    })
  end,
}

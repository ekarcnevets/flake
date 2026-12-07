return {
  "tiny-inline-diagnostic.nvim",
  event = "LspAttach",
  after = function()
    require("tiny-inline-diagnostic").setup({
      preset = "modern",
      options = {
        show_source = { enabled = true },
        multilines = { enabled = true },
      },
    })
  end,
}

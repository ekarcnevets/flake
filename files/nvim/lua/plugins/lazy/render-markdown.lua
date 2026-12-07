return {
  "render-markdown.nvim",
  ft = { "markdown" },
  cmd = { "RenderMarkdown" },
  after = function()
    require("render-markdown").setup({
      completions = {
        blink = { enabled = true },
      },
      heading = {
        sign = false,
      },
      code = {
        sign = false,
        width = "block",
        right_pad = 1,
      },
    })
  end,
}

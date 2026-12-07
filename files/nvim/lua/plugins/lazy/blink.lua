return {
  "blink.cmp",
  event = { "BufReadPre", "BufNewFile", "InsertEnter", "CmdlineEnter" },
  before = function()
    vim.cmd.packadd("friendly-snippets")
  end,
  after = function()
    require("blink.cmp").setup({
      keymap = { preset = "super-tab" },
      completion = {
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 250,
        },
        accept = {
          auto_brackets = {
            enabled = true,
            kind_resolution = {
              blocked_filetypes = { "typescriptreact", "javascriptreact" },
            },
          },
        },
        menu = {
          draw = {
            columns = {
              { "label", "label_description", gap = 1 },
              { "kind_icon", "kind" },
            },
          },
        },
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
        providers = {
          lsp = { score_offset = 90 },
          snippets = { score_offset = 85 },
          buffer = { score_offset = 5 },
          path = {
            score_offset = 3,
            opts = {
              trailing_slash = false,
              label_trailing_slash = true,
              get_cwd = function(ctx)
                return vim.fn.expand(("#%d:p:h"):format(ctx.bufnr))
              end,
              show_hidden_files_by_default = false,
            },
          },
        },
      },
      fuzzy = { implementation = "prefer_rust_with_warning" },
      signature = { enabled = false },
    })
  end,
}

vim.diagnostic.config({
  -- Rendered by tiny-inline-diagnostic.nvim on LspAttach
  virtual_text = false,
  severity_sort = true,
  float = {
    source = true,
  },
})

-- Built-in Neovim 0.12 defaults kept intact: gra (code action), grn (rename),
-- grx (codelens), K (hover), <C-s> in insert mode (signature help).
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
  callback = function(args)
    local buf = args.buf
    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = buf, silent = true, desc = desc })
    end

    map("gd", function()
      Snacks.picker.lsp_definitions()
    end, "Go to definition")
    map("gD", vim.lsp.buf.declaration, "Go to declaration")
    map("grr", function()
      Snacks.picker.lsp_references()
    end, "References")
    map("gri", function()
      Snacks.picker.lsp_implementations()
    end, "Go to implementation")
    map("grt", function()
      Snacks.picker.lsp_type_definitions()
    end, "Type definition")
    map("gO", function()
      Snacks.picker.lsp_symbols()
    end, "Document symbols")

    map("<leader>ca", vim.lsp.buf.code_action, "Code action")
    map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
  end,
})

-- Server overrides live in after/lsp/<name>.lua (merged onto nvim-lspconfig)
vim.lsp.enable({
  "basedpyright",
  "gopls",
  "lua_ls",
  "nixd",
  "ruff",
  "vtsls",
  "yamlls",
})

---@type vim.lsp.Config
return {
  on_attach = function(client)
    -- Let basedpyright own hover docs
    client.server_capabilities.hoverProvider = false
  end,
}

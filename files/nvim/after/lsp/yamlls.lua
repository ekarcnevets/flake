---@type vim.lsp.Config
return {
  settings = {
    yaml = {
      schemas = {
        ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
        ["https://json.schemastore.org/github-action.json"] = "/.github/actions/*/action.yml",
        ["https://json.schemastore.org/ansible-stable-2.9.json"] = "/roles/tasks/*.{yml,yaml}",
        ["https://json.schemastore.org/prettierrc.json"] = "/.prettierrc.{yml,yaml}",
        ["https://json.schemastore.org/kustomization.json"] = "/kustomization.{yml,yaml}",
        ["https://json.schemastore.org/chart.json"] = "/Chart.{yml,yaml}",
        ["https://json.schemastore.org/circleciconfig.json"] = "/.circleci/**/*.{yml,yaml}",
      },
    },
  },
}

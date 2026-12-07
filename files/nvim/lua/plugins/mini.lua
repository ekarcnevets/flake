require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

vim.schedule(function()
  require("mini.ai").setup({ n_lines = 500 })
  require("mini.pairs").setup()
  require("mini.surround").setup({
    mappings = {
      add = "gsa",
      delete = "gsd",
      find = "gsf",
      find_left = "gsF",
      highlight = "gsh",
      replace = "gsr",
      update_n_lines = "gsn",
    },
  })
end)

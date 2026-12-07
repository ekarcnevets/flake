vim.loader.enable()

vim.g.mapleader = " "
vim.g.maplocalleader = " "

for _, plugin in ipairs({
  "2html_plugin",
  "getscript",
  "getscriptPlugin",
  "gzip",
  "logipat",
  "matchit",
  "netrw",
  "netrwFileHandlers",
  "netrwPlugin",
  "netrwSettings",
  "rrhelper",
  "spellfile_plugin",
  "tar",
  "tarPlugin",
  "tohtml",
  "tutor",
  "vimball",
  "vimballPlugin",
  "zip",
  "zipPlugin",
}) do
  vim.g["loaded_" .. plugin] = 1
end

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lsp")

require("plugins.snacks")
require("plugins.mini")
require("lz.n").load("plugins.lazy")

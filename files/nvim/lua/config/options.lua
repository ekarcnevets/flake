-- Native Neovim 0.12 message/cmdline UI (replaces noice.nvim)
require("vim._core.ui2").enable()

local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.showmatch = true
opt.showmode = false
opt.splitright = true
opt.splitbelow = true
opt.swapfile = false
opt.undofile = true
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true
opt.wrap = true
opt.linebreak = true
opt.breakindent = true
opt.mouse = ""
opt.modelines = 5
opt.updatetime = 250
opt.timeoutlen = 300
opt.scrolloff = 6
opt.sidescrolloff = 8
opt.confirm = true
opt.winborder = "rounded"
opt.completeopt = { "menu", "menuone", "noselect" }
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.signcolumn = "yes:1"
opt.statuscolumn = "%=%s%C%l "
opt.laststatus = 3
opt.showtabline = 1
opt.shortmess:append("I")

if vim.env.TERM_PROGRAM ~= "ghostty" then
  opt.guicursor = ""
end

-- Clean native tabline (only shown when >1 tab is open)
function _G.custom_tabline()
  local s = ""
  local current = vim.fn.tabpagenr()
  for i = 1, vim.fn.tabpagenr("$") do
    local win = vim.fn.tabpagewinnr(i)
    local buflist = vim.fn.tabpagebuflist(i)
    local buf = buflist[win]
    local path = vim.api.nvim_buf_get_name(buf)
    local name = path == "" and "[No Name]" or vim.fn.fnamemodify(path, ":t")
    local modified = vim.bo[buf].modified and " ●" or ""
    local icon = ""
    if _G.MiniIcons then
      local ic = MiniIcons.get("file", name)
      if ic and ic ~= "" then
        icon = ic .. " "
      end
    end
    local hl = i == current and "%#TabLineSel#" or "%#TabLine#"
    s = s .. hl .. "%" .. i .. "T " .. i .. " " .. icon .. name .. modified .. " "
  end
  return s .. "%#TabLineFill#%T"
end

vim.o.tabline = "%!v:lua.custom_tabline()"

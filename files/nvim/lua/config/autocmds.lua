local augroup = vim.api.nvim_create_augroup("user_config", { clear = true })

require("fleet-theme").setup({
  undercurl = true,
  underline = true,
  bold = true,
  italic = true,
  strikethrough = true,
  invert_selection = false,
  invert_signs = false,
  invert_tabline = false,
  invert_intend_guides = false,
  inverse = true,
  contrast = "hard",
  palette_overrides = {},
  overrides = {},
  dim_inactive = false,
  transparent_mode = false,
})

local applying_theme = false
local function apply_theme(bg)
  local target = bg == "light" and "github_light" or "fleet"
  if applying_theme or vim.g.colors_name == target then
    return
  end
  applying_theme = true
  vim.cmd.colorscheme(target)
  applying_theme = false
end

local function sync_appearance()
  -- Re-query terminal background (OSC 11) and fall back to async macOS check
  -- for terminals that don't push unsolicited DEC mode 2031 notifications.
  if #vim.api.nvim_list_uis() > 0 then
    vim.api.nvim_ui_send("\027]11;?\007")
  end
  if vim.fn.has("mac") == 1 then
    vim.system({ "defaults", "read", "-g", "AppleInterfaceStyle" }, { text = true }, function(res)
      local detected = (res.code == 0 and res.stdout and res.stdout:match("Dark")) and "dark" or "light"
      vim.schedule(function()
        if vim.o.background ~= detected then
          vim.o.background = detected
        else
          apply_theme(detected)
        end
      end)
    end)
  end
end

-- Defer initial theme load to VimEnter so github_light's internal
-- `vim.o.background = "light"` runs after Neovim's VimEnter guard and doesn't
-- delete Neovim's built-in TermResponse OSC 11 / DEC 2031 autocmd.
vim.api.nvim_create_autocmd("VimEnter", {
  group = augroup,
  once = true,
  nested = true,
  callback = function()
    apply_theme(vim.o.background)
  end,
})

vim.api.nvim_create_autocmd("OptionSet", {
  group = augroup,
  pattern = "background",
  nested = true,
  callback = function()
    apply_theme(vim.v.option_new)
  end,
})

vim.api.nvim_create_autocmd("FocusGained", {
  group = augroup,
  callback = sync_appearance,
})

vim.api.nvim_create_user_command("RefreshTheme", sync_appearance, {
  desc = "Refresh colorscheme from terminal/system appearance",
})

-- Native Treesitter highlighting and folds
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  callback = function(args)
    if pcall(vim.treesitter.start, args.buf) then
      vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.wo[0][0].foldmethod = "expr"
    end
  end,
})

-- Highlight yanked text briefly
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function()
    vim.hl.on_yank({ timeout = 150 })
  end,
})

-- Keep splits balanced when terminal resizes
vim.api.nvim_create_autocmd("VimResized", {
  group = augroup,
  callback = function()
    local tab = vim.fn.tabpagenr()
    vim.cmd("tabdo wincmd =")
    vim.cmd("tabnext " .. tab)
  end,
})

-- Close auxiliary windows with q
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "checkhealth", "help", "lspinfo", "man", "qf" },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = event.buf, silent = true })
  end,
})

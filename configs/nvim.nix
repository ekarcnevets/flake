{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    sideloadInitLua = true;
    withRuby = false;
    withPython3 = false;
    withNodeJs = false;

    extraPackages = with pkgs; [
      fd
      ripgrep
      tree-sitter

      # LSP servers
      basedpyright
      gopls
      lua-language-server
      nixd
      ruff
      vtsls
      yaml-language-server

      # Formatters
      gofumpt
      nixfmt
      shfmt
      stylua
    ];

    plugins = with pkgs.vimPlugins; [
      # Loaded at startup
      lz-n
      nvim-treesitter.withAllGrammars
      nvim-lspconfig
      snacks-nvim
      mini-nvim
      fleet-theme-nvim
      github-nvim-theme

      # Lazy-loaded via lz.n
      {
        plugin = blink-cmp;
        optional = true;
      }
      {
        plugin = friendly-snippets;
        optional = true;
      }
      {
        plugin = conform-nvim;
        optional = true;
      }
      {
        plugin = gitsigns-nvim;
        optional = true;
      }
      {
        plugin = flash-nvim;
        optional = true;
      }
      {
        plugin = lualine-nvim;
        optional = true;
      }
      {
        plugin = render-markdown-nvim;
        optional = true;
      }
      {
        plugin = tiny-inline-diagnostic-nvim;
        optional = true;
      }
      {
        plugin = which-key-nvim;
        optional = true;
      }
    ];
  };

  xdg.configFile."nvim" = {
    source = ../files/nvim;
    recursive = true;
  };
}

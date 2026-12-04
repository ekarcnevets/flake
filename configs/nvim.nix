{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    withRuby = false;
    withPython3 = true;
    extraPackages = with pkgs; [
      fd
      gopls
      lua-language-server
      nil
      pyright
      ripgrep
      tree-sitter
      yaml-language-server
    ];

    plugins = with pkgs.vimPlugins; [
      vim-nix
      telescope-nvim
      plenary-nvim
      nvim-treesitter.withAllGrammars
      lualine-nvim
      github-nvim-theme
      gruvbox-nvim
      fleet-theme-nvim
      blink-cmp
      friendly-snippets
      telescope-fzf-native-nvim
      telescope-ui-select-nvim
      trouble-nvim
      nvim-lspconfig
      snacks-nvim
      noice-nvim
      nvim-notify
      which-key-nvim
      nui-nvim
      lspsaga-nvim
      nvim-web-devicons
      nvim-surround
    ];

    initLua = builtins.readFile ../files/nvim/init.lua;
  };
}

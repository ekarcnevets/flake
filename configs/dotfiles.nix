{ ... }: {
  # Config files deployed verbatim from files/
  home.file = {
    ".aerospace.toml".source = ../files/aerospace.toml;
    ".config/ghostty/config".source = ../files/ghostty/config;
    ".config/ghostty/shaders/cursor_smear_fade.glsl".source =
      ../files/ghostty/shaders/cursor_smear_fade.glsl;
    ".config/rex/init.lua".source = ../files/rex/init.lua;
    ".config/zed/settings.json".source = ../files/zed/settings.json;
  };
}

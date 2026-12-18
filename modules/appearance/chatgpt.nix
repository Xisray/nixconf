{
  flake.nixosModules.appearance = {
    config,
    lib,
    ...
  }: let
    cfg = config.appearance;
    variant =
      if cfg.polarity == "dark"
      then "Dark"
      else "Light";
  in {
    options.appearance.targets.chatgpt.enable = lib.mkEnableOption "theme colors for the ChatGPT desktop app";

    config = lib.mkIf (cfg.hasScheme && cfg.targets.chatgpt.enable) {
      fpatcher.chatgpt-style = {
        path = ".codex/config.toml";
        format = "toml";
        before = "umask 077";
        content.desktop = {
          appearanceTheme = cfg.polarity;
          "appearance${variant}ChromeTheme" = with cfg.colors.withHashtag; {
            accent = primary;
            accentSource = "custom";
            ink = base05;
            surface = base00;
            contrast =
              if cfg.polarity == "dark"
              then 60
              else 45;
            fonts = {};
            opaqueWindows = false;
            semanticColors = {
              diffAdded = base0B;
              diffRemoved = base08;
              skill = base0E;
            };
          };
        };
      };
    };
  };
}

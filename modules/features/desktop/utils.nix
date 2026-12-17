{moduleWithSystem, ...}: {
  flake.nixosModules.utils = moduleWithSystem (
    {self', ...}: {
      lib,
      pkgs,
      ...
    }: let
      # 0.4.8 requires a capture protocol unavailable in Niri 26.04.
      hyprpicker = pkgs.hyprpicker.overrideAttrs (finalAttrs: {
        version = "0.4.7";
        src = pkgs.fetchFromGitHub {
          owner = "hyprwm";
          repo = "hyprpicker";
          tag = "v${finalAttrs.version}";
          hash = "sha256-ABumeksE8Bvtdb6g4vJ2jA9BLlYHnXU86VAuKJhBPoY=";
        };
      });
      ocr = self'.packages.ocr;
      sshot = self'.packages.sshot;
    in {
      appearance.targets.slurp.enable = true;
      environment.systemPackages = [pkgs.wl-clipboard];
      preferences.binds = {
        "Mod+Shift+C".action = [
          (lib.getExe hyprpicker)
          "--autocopy"
          "--scale=2.0"
          "--radius=100"
        ];
        "Mod+Shift+X" = {action = [(lib.getExe ocr)];};
        "Ctrl+Print" = {action = [(lib.getExe sshot)];};
        "Mod+Shift+S" = {action = [(lib.getExe sshot)];};
      };
    }
  );
}

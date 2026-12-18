{self, ...}: {
  flake.nixosModules.common = {
    lib,
    pkgs,
    pkgsUnfree,
    inputs,
    ...
  }: {
    imports = [
      self.nixosModules.unfree
      self.nixosModules.appearance
      self.nixosModules.preferences
      self.nixosModules.boot
      self.nixosModules.network
      self.nixosModules.audio
      self.nixosModules.locale
      self.nixosModules.nix
      self.nixosModules.impermanence
      self.nixosModules.sops
      self.nixosModules.homefs
      self.nixosModules.xdg
      self.nixosModules.niri
      self.nixosModules.noctalia
      self.nixosModules.usb
      self.nixosModules.qbittorrent
      self.nixosModules.syncthing
      self.nixosModules.firefox
      self.nixosModules.clash-verge
      self.nixosModules.keepassxc
      self.nixosModules.kitty
      self.nixosModules.shell
      self.nixosModules.telegram
      self.nixosModules.utils
      self.nixosModules.voxtype
      self.nixosModules.podman
      self.nixosModules.libvirtd
      self.nixosModules.libreoffice
      self.nixosModules.fpatcher
      self.nixosModules.qview
      self.nixosModules.mpv
      self.nixosModules.codex-app
    ];
    appearance.wallpapers.source = inputs.wallpapers;
    appearance.fonts.packages = [pkgsUnfree.corefonts pkgsUnfree.vista-fonts];
    preferences.persistence.data.directories = [
      "Downloads"
      "Documents"
      "Projects"
      "Pictures"
      ".ssh"
    ];
    programs.nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc.lib
        zlib
        openssl
      ];
    };

    fonts.fontconfig = {
      enable = true;
      antialias = true;
      hinting = {
        enable = true;
        style = "slight";
      };
      subpixel = {
        rgba = "rgb";
      };
    };
  };
}

{
  flake.nixosModules.podman = {pkgs, ...}: {
    virtualisation.podman = {
      enable = true;
      dockerCompat = true;
      defaultNetwork.settings.dns_enabled = true;
    };
    environment.systemPackages = with pkgs; [
      podman-compose
    ];
    preferences.persistence = {
      directories = [
        "/var/lib/containers"
      ];
      data.directories = [
        ".local/share/containers"
      ];
    };
  };
}

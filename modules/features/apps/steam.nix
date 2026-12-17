{
  flake.nixosModules.steam = {
    config,
    pkgs,
    ...
  }: {
    programs.steam = {
      enable = true;
      # extraPackages = [config.appearance.cursor.package];
      # package = pkgs.steam.override {
      #   extraProfile = ''
      #     export XCURSOR_PATH="${config.appearance.cursor.package}/share/icons''${XCURSOR_PATH:+:$XCURSOR_PATH}"
      #   '';
      # };
    };
    boot.kernel.sysctl = {
      # "kernel.sched_cfs_bandwidth_slice_us" = 3000;
      "net.ipv4.tcp_fin_timeout" = 5;
      "kernel.split_lock_mitigate" = 0;
      "vm.max_map_count" = 2147483642;
    };
    preferences.persistence.data.directories = [
      ".local/share/Steam"
    ];
  };
}

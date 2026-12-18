{
  flake.nixosModules.codex-app = {
    pkgsUnfree,
    config,
    inputs,
    ...
  }: let
    chatgpt =
      if (config.preferences.proxy != null)
      then
        (
          inputs.wrappers.lib.wrapPackage {
            pkgs = pkgsUnfree;
            package = pkgsUnfree.chatgpt;
            env = config.preferences.proxy.env;
          }
        )
      else pkgsUnfree.chatgpt;
  in {
    user.packages = [
      chatgpt
    ];
    appearance.targets.chatgpt.enable = true;
    preferences.persistence = {
      data.directories = [
        ".codex"
        ".config/Codex"
        ".local/state/codex"
      ];
      cache.directories = [
        ".cache/codex-runtimes"
      ];
    };
  };
}

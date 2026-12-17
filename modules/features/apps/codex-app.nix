{
  flake.nixosModules.codex-app = {
    pkgs,
    config,
    inputs,
    ...
  }: let
    chatgpt =
      if (config.preferences.proxy != null)
      then
        (
          inputs.wrappers.lib.wrapPackage {
            inherit pkgs;
            package = pkgs.chatgpt;
            env = config.preferences.proxy.env;
          }
        )
      else pkgs.chatgpt;
  in {
    user.packages = [
      chatgpt
    ];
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

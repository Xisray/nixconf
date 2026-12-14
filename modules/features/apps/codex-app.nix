{
  flake.nixosModules.codex-app = {
    pkgs,
    inputs,
    ...
  }: {
    user.packages = [
      inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.codex
    ];
  };
}

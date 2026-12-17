# Repository Guidelines

## Project Structure & Module Organization

This repository contains a personal NixOS configuration. `flake.nix` defines inputs and imports modules from `modules/` through `import-tree`. Host configurations, hardware definitions, and disk layouts live in `modules/hosts/<host>/` for `nixos` and `tanshi`. Shared imports live in `modules/profiles/`.

Place application, desktop, service, system, or terminal configuration in the corresponding `modules/features/` subdirectory. `modules/preferences/` defines shared options, `modules/wrappers/` packages configured applications, and `modules/appearance/` contains themes and Mustache templates. Encrypted secrets live in `secrets/`.

## Build, Test, and Development Commands

- `nix develop .#nix --impure` opens the Nix development shell with the Alejandra pre-commit hook.
- `nix fmt` formats Nix files using the flake formatter.
- `nix flake check --no-build` evaluates flake checks without building their outputs.
- `nix build .#nixosConfigurations.nixos.config.system.build.toplevel --no-link` builds the `nixos` system without activating it. Substitute `tanshi` to validate the laptop.

New files must be tracked by Git for flake evaluation to include them. Review changes before staging new modules.

## Coding Style & Naming Conventions

Use two-space indentation and run Alejandra on `.nix` files. Follow nearby modules’ `flake.nixosModules.<name>` pattern and use descriptive, lowercase filenames such as `modules/features/apps/keepassxc.nix`. Add shared modules to the appropriate profile or host imports. Avoid editing the generated `.pre-commit-config.yaml` directly.

## Testing Guidelines

There is no dedicated test suite or coverage threshold. Run `nix flake check --no-build` and build the affected host’s system toplevel for configuration changes. Review `modules/hosts/<host>/disko.nix` carefully. `install.sh` wipes the target disk during installation.

## Commits & Pull Requests

Git history uses Conventional Commit subjects with scopes, such as `feat(apps): add codex-app nixos module` and `fix(fish): append package binaries to PATH in shell wrapper`. Keep changes focused. In pull requests, describe the affected modules and hosts, list validation commands and results, and link related issues when available. Include screenshots for visual changes.

## Security & Configuration

Keep plaintext secrets out of Git. The repository uses SOPS with age for `secrets/*.yaml`; follow `.sops.yaml` when editing encrypted values.

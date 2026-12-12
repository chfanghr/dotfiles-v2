# AGENTS.md

## Repo
- Nix flake dotfiles repo.
- Root entrypoint is `flake.nix`.
- `configurations.nix` is the source of truth for `nixosConfigurations` and `deploy.nodes`.
- Host configs live under `hosts/<Name>/default.nix`.
- Disk layouts usually live beside the host as `disko.nix` or `disko-config.nix`.
- AI Agents should commit their changes with their model name as the auther. The human involved should be the co-author, whose identity should be source with `git config --global --list`.  

## Commit Messages
- Use the format `<hostname>: <thing that you did>`.
- Always write the hostname in lowercase.
- For repository-wide changes, omit the `<hostname>:` prefix.
- Do not commit changes without the human's explicit instruction.

## Common Commands
- `nix develop` - enter the repo dev shell with deploy, disko, agenix, nixos-anywhere, and related tools.
- `nix flake check` - run the flake checks.
- `nixos-rebuild build .#<hostname>` - build a host configuration without switching it.
- `deploy .#<host>` - deploy a host through deploy-rs. Use `-s` to skip unnecessary evaluation.

## NixOS Tests
- Put individual NixOS test definitions under `tests/`.
- Use the top-level `tests.nix` as the flake-parts adapter that turns those definitions into `checks` outputs.
- Import `tests.nix` from `flake.nix`, rather than wiring individual tests there.
- NixOS VM tests are Linux-only; gate their flake-parts outputs so they are not evaluated on macOS.

## Formatting / Lint
- `pre-commit run --all-files` - format and lint the repo with the configured hooks.
- Pre-commit only enforces `alejandra` and `deadnix`.
- `.pre-commit-config.yaml` is generated. Do not edit it directly.

## Deployment
- Deployments use `deploy-rs` through `deploy .#<host>`.
- Deploys always prompt for your sudo password.
- Deploy settings are defined in `configurations.nix`.
- Each host there maps to a deploy node with `sshUser = "fanghr"` and remote `root`.

## Disk Layouts
- Disk layout changes are host-specific and usually live in `hosts/<Host>/disko*.nix`.
- Most hosts import `inputs.disko.nixosModules.default`.
- Apollo-style ZFS hosts need `boot.zfs.extraPools` and `networking.hostId` kept consistent with the disko layout.
- Some hosts have extra initrd unlock/key-import logic on top of disko, especially for encrypted ZFS.

## Secrets
- Secrets are managed with `agenix` and live under `secrets/`.

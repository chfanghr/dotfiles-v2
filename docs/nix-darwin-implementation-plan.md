# nix-darwin implementation plan

## Goal

Manage macOS machines from this repository without changing the existing NixOS
host model or adding macOS machines to the NixOS deploy-rs nodes.

Mac-specific host configuration belongs under `hosts/<Name>/`. The flake has
separate configuration modules for each operating system:

- `nixos-configurations.nix` owns `nixosConfigurations` and deploy-rs nodes.
- `darwin-configurations.nix` owns `darwinConfigurations`.

## Current implementation

- Added the `nix-darwin` flake input on the `nix-darwin-26.11` branch and made
  it follow this repository's `nixpkgs`.
- Imported both configuration modules from `flake.nix`; renamed
  `configurations.nix` to `nixos-configurations.nix` without changing its
  NixOS host definitions.
- Added `hosts/MacBook/default.nix` as an initial Apple Silicon host example.
  Its hostname, architecture, user, and `system.stateVersion` must be checked
  against the target Mac before deployment. `system.stateVersion` is a
  one-time compatibility baseline and should not be casually changed later.
- Added `modules/home-manager/fanghr/darwin.nix` as a deliberately selective
  Home Manager entry point. It reuses the shared module and a small set of
  CLI/developer modules rather than importing the full Linux-oriented
  `default.nix`.
- Made Zsh's VTE integration conditional on Linux.
- Kept Linux graphical, gaming, and service modules (including
  Niri/Noctalia and `vscode-server`) out of the initial Mac Home Manager
  imports.

## Home Manager compatibility policy

Treat Home Manager modules as portable only after evaluating them for the
target Darwin system. A module may evaluate successfully while still having
unwanted runtime assumptions, so review both options and generated activation
files.

1. **Use explicit import sets.** Keep the Linux/NixOS default imports intact.
   Add modules to the Darwin import list intentionally rather than sharing the
   entire profile and disabling incompatible options after the fact.
2. **Separate by platform when behavior differs.** Prefer distinct Linux and
   Darwin entry points, or small platform-specific modules. For a genuinely
   shared module with one platform-specific setting, use
   `pkgs.stdenv.hostPlatform.isLinux` / `.isDarwin` at that setting.
3. **Keep Linux services and desktop integrations Linux-only.** In
   particular, review systemd user services, Wayland/compositor settings,
   Linux-only packages, device integrations, and graphical portal settings
   before importing them on macOS.
4. **Check package availability and architecture.** Evaluate every selected
   package and flake package reference on `aarch64-darwin` or
   `x86_64-darwin`, as applicable. Do not assume a package available on Linux
   is available for Darwin.
5. **Keep shared abstractions genuinely shared.** Review `modules/shared`
   before broadening its use; it contains location/networking concepts that
   may be irrelevant on a Mac. Split portable dotfile properties from
   platform-specific policy if that coupling grows.
6. **Make Homebrew opt-in.** Use nix-darwin's Homebrew integration only where
   it adds value, and avoid enabling cleanup/uninstall behavior until the
   generated Brewfile and activation behavior have been reviewed on the Mac.

## Next steps

1. **Confirm the first target Mac.** Replace the example `MacBook` name,
   `aarch64-darwin` system, and `/Users/fanghr` values if they do not match the
   machine. Confirm the nix-darwin and Home Manager release branches are
   intentionally aligned with the repository's nixpkgs release.
2. **Audit selected Home Manager modules.** Review generated configurations
   for Git, Jujutsu, Neovim/NVF, OpenCode, SSH, Zsh, and direnv on the actual
   target. Remove or adapt any Linux assumptions discovered during runtime
   testing.
3. **Add only needed macOS system settings.** Introduce nix-darwin settings
   (for example keyboard, Dock, Finder, and shell settings) in the Mac host or
   focused Darwin modules. Keep user-specific application preferences in
   Home Manager.
4. **Decide package ownership.** Prefer Nix for reproducible CLI tools and
   applications with good Darwin support. Use Homebrew selectively for
   applications that need macOS-native installation or are unavailable in
   nixpkgs. Document any App Store or manual-install requirements.
5. **Validate before activation.** Evaluate the Darwin system and HM
   activation package, inspect the derivation closure and generated
   activation/config files, then build on a Darwin machine. Do not run
   `darwin-rebuild switch` until the target identity, state version, user
   paths, and activation effects have been reviewed.
6. **Test on a non-critical Mac first.** Back up important settings, apply
   with a reversible workflow, and verify login shell, GUI app integration,
   secrets access, and repeated activation behavior.
7. **Add ongoing checks.** Keep `nix flake show` and Darwin evaluation in the
   validation routine. Consider a Darwin CI build/evaluation where runner
   availability and project policy permit; keep Linux-only NixOS VM tests
   gated as they are today.

## Validation performed for this WIP

- `nix eval .#darwinConfigurations.MacBook.system`
- `nix eval .#darwinConfigurations.MacBook.config.home-manager.users.fanghr.home.activationPackage.drvPath`
- `nix eval .#nixosConfigurations.Anemoi.config.networking.hostName`
- `nix flake show --no-write-lock-file --all-systems`
- Alejandra formatting check on the changed Nix files
- Darwin Home Manager dry run (evaluation only; not built)

The Darwin Home Manager dry run reported a large closure (about 3.3 GiB to
download), so a full build was not run in this environment. No configuration
has been activated on a Mac.

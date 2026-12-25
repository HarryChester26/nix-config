# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A Nix flake that manages one Apple Silicon MacBook with nix-darwin, nix-homebrew and Home Manager (as a nix-darwin module). The only output is `darwinConfigurations.hb`.

The owner is learning Nix and wants to build this config themselves. Keep the few-files layout below: don't split it into more modules unless asked. Prefer small edits to the existing files, and explain them.

## Commands

```sh
# Apply
sudo darwin-rebuild switch --flake .#hb

# Build without activating (useful to check changes)
nix build .#darwinConfigurations.hb.system --no-link

# Go back to the previous generation
sudo darwin-rebuild --rollback

# Format and lint (both tools are installed by modules/packages.nix)
nixfmt $(git ls-files '*.nix')
statix check .

# Update inputs
nix flake update
```

Flakes only see files tracked by git: a newly created file must be `git add`ed before it can be evaluated.

## Layout

- `flake.nix` — inputs, and `darwinConfigurations.hb`, including the nix-homebrew and Home Manager setup.
- `hosts/macbook.nix` — system-level settings (nix-darwin): macOS defaults, Dock, fonts, Homebrew, Python, Touch ID.
- `modules/packages.nix` — a plain list of command-line packages, not a module. `hosts/macbook.nix` imports it with `{ inherit pkgs; }`.
- `home/common.nix` — user programs (Home Manager): WezTerm, zsh, zoxide, eza, Oh My Posh.
- `home/darwin.nix` — username, home folder, xresources and OmniWM.
- `wezterm.lua`, `ohmyposh/`, `omniwm-settings.luau` — the programs' own config files. `ohmyposh/zen.toml` is the active theme.

## Things to know

- Optional files are guarded with `builtins.pathExists` (`constants.lua`/`commands.lua` in `home/common.nix`, `omniwm-settings.luau` in `home/darwin.nix`) so the config still evaluates when they are absent.
- `omniwm-settings.luau` is linked with `mkOutOfStoreSymlink`, so OmniWM's Settings window writes straight into this repo. The link uses the absolute path `/Users/hiepbui/nix`.
- New inputs should make their nixpkgs `follow` the root `nixpkgs` (unstable).
- Homebrew `onActivation.cleanup = "none"` deliberately leaves unmanaged brew apps alone.

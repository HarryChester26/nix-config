# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A Nix flake that manages one Apple Silicon MacBook with nix-darwin, nix-homebrew and Home Manager (as a nix-darwin module). The only output is `darwinConfigurations.hb`. The owner is using this repo to learn Nix, so keep modules small and comments useful to a beginner.

## Commands

```sh
# Apply
sudo darwin-rebuild switch --flake .#hb

# Build without activating (useful to check changes)
nix build .#darwinConfigurations.hb.system --no-link

# Go back to the previous generation
sudo darwin-rebuild --rollback

# Format and lint (both tools are installed by modules/darwin/packages.nix)
nixfmt $(git ls-files '*.nix')
statix check .

# Update inputs
nix flake update
```

Flakes only see files tracked by git: a newly created file must be `git add`ed before it can be evaluated.

## Architecture

- `flake.nix` — inputs, and `darwinConfigurations.hb`. The username is defined once here.
- `hosts/macbook/` — facts about this machine (platform, user, state version) and the spicetify on/off switch. Imports `modules/darwin`.
- `modules/darwin/` — system-level nix-darwin modules, one concern per file. `home-manager.nix` connects Home Manager and loads `modules/home`.
- `modules/home/` — user-level Home Manager modules, one program per file. A program with its own config files gets a folder with those files beside its `default.nix`.

Each folder's `default.nix` lists its modules in `imports`; add new modules there.

Patterns to preserve:

- `inputs` and `username` are available to every module, via `specialArgs` (nix-darwin) and `extraSpecialArgs` (Home Manager). Don't hard-code the username.
- A module that needs a third-party flake imports that flake's module itself (see `spicetify.nix`, `homebrew.nix`).
- Optional files are guarded with `builtins.pathExists` (`constants.lua`/`commands.lua` in `modules/home/wezterm`, `settings.luau` in `modules/home/omniwm`) so the config still evaluates when they are absent.
- `modules/home/omniwm/settings.luau` is linked with `mkOutOfStoreSymlink`, so OmniWM's Settings window writes straight into this repo. The link uses the absolute path `~/nix`.
- New inputs should make their nixpkgs `follow` the root `nixpkgs` (unstable).
- Homebrew `onActivation.cleanup = "none"` deliberately leaves unmanaged brew apps alone.

## Known issue: Spotify download

Spicetify patches Spotify at build time, and nixpkgs fetches the Spotify DMG from web.archive.org, which sometimes returns HTTP 429. This fails the whole system build. Retry later, or set `programs.spicetify.enable = false` in `hosts/macbook/default.nix` in the meantime.

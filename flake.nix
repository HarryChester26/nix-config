{
  description = "HiepBui's MacBook, managed with nix-darwin and Home Manager";

  # Inputs: the other flakes this one depends on. Exact versions are pinned in
  # flake.lock; `nix flake update` moves them forward.
  # `follows` makes an input reuse our nixpkgs instead of bringing its own.
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-homebrew.url = "github:zhaofengli-wip/nix-homebrew";

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # Outputs: what this flake builds.
  # Apply with: sudo darwin-rebuild switch --flake .#hb
  outputs =
    inputs:
    let
      username = "hiepbui";
    in
    {
      darwinConfigurations.hb = inputs.nix-darwin.lib.darwinSystem {
        # specialArgs are extra arguments every module can ask for,
        # e.g. `{ pkgs, username, ... }:`.
        specialArgs = { inherit inputs username; };
        modules = [ ./hosts/macbook ];
      };
    };
}

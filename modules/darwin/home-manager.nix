# Runs Home Manager as part of darwin-rebuild, and hands it modules/home.
{ inputs, username, ... }:
{
  imports = [ inputs.home-manager.darwinModules.home-manager ];

  home-manager = {
    useGlobalPkgs = true; # share the system's nixpkgs and its config
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs username; };
    users.${username} = ../home;
  };
}

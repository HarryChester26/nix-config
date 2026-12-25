# System-level (nix-darwin) modules. Importing a directory loads its
# default.nix, so this list is the table of contents for modules/darwin.
# Options: https://nix-darwin.github.io/nix-darwin/manual/
{
  imports = [
    ./defaults.nix
    ./dock.nix
    ./fonts.nix
    ./home-manager.nix
    ./homebrew.nix
    ./nix.nix
    ./packages.nix
    ./python.nix
    ./security.nix
    ./spicetify.nix
  ];
}

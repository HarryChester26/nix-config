# Programs that only need installing. A program with configuration gets its own
# module instead. Search: https://search.nixos.org/packages
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Editors and documents
    neovim
    typst

    # Languages and compilers
    gcc
    lua
    nodejs
    yarn

    # Git
    gh
    git
    lazygit

    # Command-line tools
    fastfetch
    fd
    ripgrep

    # Nix tools
    nixfmt
    statix

    # Mac apps
    maccy
    rectangle
  ];
}

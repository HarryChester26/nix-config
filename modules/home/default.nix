# User-level (Home Manager) modules: programs and dotfiles in your home folder.
# Options: https://home-manager-options.extranix.com/
{ username, ... }:
{
  imports = [
    ./eza.nix
    ./oh-my-posh
    ./omniwm
    ./wezterm
    ./xresources.nix
    ./zoxide.nix
    ./zsh.nix
  ];

  home = {
    inherit username;
    homeDirectory = "/Users/${username}";

    # Compatibility marker, not a version to bump on updates.
    stateVersion = "26.11";
  };
}

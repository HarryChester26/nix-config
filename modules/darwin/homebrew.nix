# nix-homebrew installs Homebrew itself; nix-darwin's `homebrew` options decide
# what Homebrew installs. Use it for apps that are missing or awkward in nixpkgs.
{ inputs, username, ... }:
{
  imports = [ inputs.nix-homebrew.darwinModules.nix-homebrew ];

  nix-homebrew = {
    enable = true;
    user = username;
    autoMigrate = true;
  };

  homebrew = {
    enable = true;

    brews = [ "mas" ];

    casks = [
      "tor-browser"
      "claude-code@latest"
    ];

    # Mac App Store apps, as "Name" = id; find ids with `mas search`.
    masApps = { };

    onActivation = {
      cleanup = "none"; # leave apps installed outside this list alone
      autoUpdate = true;
      upgrade = true;
    };
  };
}

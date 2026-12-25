# Spotify with a theme and extensions. This only describes the setup; it is
# switched on by `programs.spicetify.enable` in hosts/macbook.
#
# Spicetify patches Spotify while building, so Nix must download Spotify.
# nixpkgs gets it from web.archive.org, which sometimes answers "429 Too Many
# Requests". That is a temporary block, not a mistake here: retry later.
#
# Themes and extensions: https://gerg-l.github.io/spicetify-nix/
{ inputs, pkgs, ... }:
let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [ inputs.spicetify-nix.darwinModules.spicetify ];

  programs.spicetify = {
    theme = spicePkgs.themes.starryNight;

    enabledExtensions = with spicePkgs.extensions; [
      volumePercentage
      fullScreen
      hidePodcasts
      shuffle
    ];
  };
}

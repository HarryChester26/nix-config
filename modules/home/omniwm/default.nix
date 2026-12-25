# OmniWM window manager, enabled only while settings.luau exists.
{ config, lib, ... }:
let
  # Where this folder is on disk. Update it if you move the repo.
  repoFolder = "${config.home.homeDirectory}/nix/modules/home/omniwm";
in
lib.mkIf (builtins.pathExists ./settings.luau) {
  # `programs.omniwm.settings` only writes the old settings.toml, so it is not
  # used here.
  programs.omniwm.enable = true;

  # Files are normally copied to the Nix store, which is read-only. This links
  # to the file in the repo instead, so changes made in OmniWM's Settings are
  # saved here (see them with `git diff`) and apply without a rebuild.
  xdg.configFile."omniwm/settings.luau" = {
    source = config.lib.file.mkOutOfStoreSymlink "${repoFolder}/settings.luau";
    force = true; # replace the settings.luau that OmniWM created itself
  };
}

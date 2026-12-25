{ config, lib, ... }:
{
  home.username = "hiepbui";
  home.homeDirectory = "/Users/hiepbui";

  xresources.properties = {
    "Xcursor.size" = 16;
    "Xft.dpi" = 172;
  };

  # OmniWM is enabled only while omniwm-settings.luau exists.
  programs.omniwm.enable = builtins.pathExists ../omniwm-settings.luau;

  # Link to the file in this repo instead of a read-only copy in the Nix store,
  # so changes made in OmniWM's Settings are saved here.
  # The path is absolute: update it if you move the repo.
  xdg.configFile = lib.mkIf config.programs.omniwm.enable {
    "omniwm/settings.luau" = {
      source = config.lib.file.mkOutOfStoreSymlink "/Users/hiepbui/nix/omniwm-settings.luau";
      force = true; # replace the settings.luau that OmniWM created itself
    };
  };
}

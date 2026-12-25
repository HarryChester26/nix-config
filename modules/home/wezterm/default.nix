# WezTerm terminal. The configuration itself is plain Lua in wezterm.lua.
{ lib, ... }:
{
  programs.wezterm = {
    enable = true;
    enableZshIntegration = true;
    extraConfig = builtins.readFile ./wezterm.lua;
  };

  # wezterm.lua can load constants.lua and commands.lua. Put them in this
  # folder (and `git add` them) to have them deployed; both are optional.
  xdg.configFile =
    lib.optionalAttrs (builtins.pathExists ./constants.lua) {
      "wezterm/constants.lua".source = ./constants.lua;
    }
    // lib.optionalAttrs (builtins.pathExists ./commands.lua) {
      "wezterm/commands.lua".source = ./commands.lua;
    };
}

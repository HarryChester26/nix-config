# defaults.nix also sets `system.defaults`: modules can set different parts of
# the same option tree, and Nix merges them.
{
  system.defaults.dock = {
    autohide = true;
    mru-spaces = false; # don't reorder Spaces by recent use
    persistent-apps = [
      "/Applications/WezTerm.app/"
      "/Applications/Vivaldi.app"
      "/Applications/Discord.app/"
      "/System/Applications/Calendar.app"
    ];
  };
}

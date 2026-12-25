# macOS preferences, the same ones `defaults write` changes.
{
  system.defaults = {
    finder = {
      AppleShowAllExtensions = true;
      FXPreferredViewStyle = "clmv"; # column view
      FXRemoveOldTrashItems = true;
    };

    NSGlobalDomain = {
      _HIHideMenuBar = true;
      AppleICUForce24HourTime = true;
      AppleInterfaceStyle = "Dark";
      KeyRepeat = 2;
    };

    loginwindow.LoginwindowText = "devops-toolbox";
    screencapture.location = "~/Pictures/screenshots";
    screensaver.askForPasswordDelay = 10;
  };
}

# Entry point for this machine: facts about the MacBook itself, plus the
# modules it uses. Everything else lives in modules/.
{ inputs, username, ... }:
{
  imports = [ ../../modules/darwin ];

  nixpkgs.hostPlatform = "aarch64-darwin";

  users.users.${username}.home = "/Users/${username}";

  # Spotify with a theme and extensions (see modules/darwin/spicetify.nix).
  # Set to false if the Spotify download fails and blocks a rebuild.
  programs.spicetify.enable = true;

  system = {
    # The user that Homebrew and the per-user macOS defaults apply to.
    primaryUser = username;

    # Record the git revision in `darwin-version`.
    configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

    # Compatibility marker, not a version to bump on updates.
    # Read `darwin-rebuild changelog` before changing it.
    stateVersion = 6;
  };
}

# A `cd` that remembers the folders you visit.
{
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    options = [ "--cmd cd" ]; # replace `cd` itself
  };
}

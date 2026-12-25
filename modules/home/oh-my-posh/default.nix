# Shell prompt. zen.toml is the active theme; base.json is a spare.
{
  programs.oh-my-posh = {
    enable = true;
    enableZshIntegration = true;
    configFile = ./zen.toml;
  };
}

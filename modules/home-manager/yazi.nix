{ pkgs, ... }:
{
  programs.yazi = {
    enable = true;
    shellWrapperName = "yy";
    # Not a built-in flavor; must be installed to ~/.config/yazi/flavors/
    flavors.gruvbox-dark = pkgs.fetchFromGitHub {
      owner = "bennyyip";
      repo = "gruvbox-dark.yazi";
      rev = "71b03f6a382188a37e76d9e0b94332ee7146ea9c";
      hash = "sha256-ctGclLIOVQIXSM+8RJL43hEx1C7ecxAgjPs7BzZHo4A=";
    };
    # `settings` -> yazi.toml, `theme` -> theme.toml (flavors belong in theme.toml)
    theme = {
      flavor = {
        dark = "gruvbox-dark";
      };
    };
  };
}

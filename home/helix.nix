{ inputs, ... }:

{
  programs.helix.enable = true;
  xdg.configFile."helix".source = inputs.helix-config;
}

{ inputs, ... }:
{
  imports = [ inputs.helium.homeModules.default ];

  programs.helium.enable = true;
}

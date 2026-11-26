{
  config,
  lib,
  pkgs,
  namespace,
  ...
}:

with lib;
with lib.${namespace};
let
  cfg = config.${namespace}.apps.google-chrome;
in
{
  options.${namespace}.apps.google-chrome = with types; {
    enable = mkBoolOpt false "Whether or not to enable Gimp.";
  };

  config = mkIf cfg.enable { environment.systemPackages = with pkgs; [ google-chrome ]; };
}

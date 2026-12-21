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
  cfg = config.${namespace}.cli-apps.glab;
in
{
  options.${namespace}.cli-apps.glab = with types; {
    enable = mkBoolOpt false "Whether or not to enable Gitlab CLI tool";
  };

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      glab
    ];
  };
}

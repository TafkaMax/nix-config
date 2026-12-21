{
  config,
  lib,
  namespace,
  ...
}:

with lib;
with lib.${namespace};
let
  cfg = config.${namespace}.suites.work;
in
{
  options.${namespace}.suites.work = with types; {
    enable = mkBoolOpt false "Whether or not to enable work PC configuration.";
  };

  config = mkIf cfg.enable {
    ${namespace} = {
      apps = {
        element = enabled;
        thunderbird = enabled;
        zoom-us = enabled;
        drawio = enabled;
        yed = enabled;
        gamja = enabled;
        spotify = enabled;
        google-chrome = enabled;
      };
<<<<<<< Updated upstream
=======
      cli-apps = {
        terraform = enabled;
        glab = enabled;
      };
>>>>>>> Stashed changes
      tools = {
        gns3 = enabled;
        #virtualbox = enabled;  # Not needed and too heavy to build. Also VB future uncertain.
        libvirtd = enabled;
        wireshark = enabled;
        apache-directory-studio = enabled;
        misc-work = enabled;
        claude-code = enabled;
        #sshfs = enabled;
      };
    };
  };
}

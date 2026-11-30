{
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.syncthing;
  host = config.networking.hostName;
  isHub = host == "hub";
  dateDir = config.services.syncthing.dataDir;
in
{
  options.modules.syncthing = {
    enable = mkEnableOption "syncthing";
  };
  config = mkIf cfg.enable {
    services.syncthing = {
    	
    };	
  };
}

{
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.services.syncthing;
in {
  options.services.syncthing = {
    enable = mkEnableOption "Syncthing";
  };
  config = mkIf cfg.enable {
    services.syncthing = {
	enable = true;
	openDefaultPorts = true;
	user = "syncthing";
	dataDir = "/var/lib/syncthing";
	configDir = "/var/lib/syncthing/.config/syncthing";

	guiAddress = "0.0.0.0:8384";
    };

    networking.firewall.allowedTCPPorts = [ 8384 ];
  };
}

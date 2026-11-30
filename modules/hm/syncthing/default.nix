{
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.syncthing;
in
{
  options.modules.syncthing = {
    enable = mkEnableOption "syncthing";
  };
  config = mkIf cfg.enable {
    services.syncthing = {
      enable = true;
      tray.enable = true;

      overrideDevices = false;
      overrideFolders = false;

      settings = {
	devices."hub".id = "LOVNM4Z-ICKEPXN-KGH5IY2-WDL4BYZ-FU4TLL7-GMAUYU6-S4DQJGX-63C2EQX";

	folders."gothic1-saves" = {
	  path = "${config.home.homeDirectory}/Faugus/gothic/drive_c/GOG Games/Gothic/Saves";
          devices = [ "hub" ];
	};
      };
    };
  };
}

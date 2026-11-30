{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:
{

  imports = [
    inputs.playit-nixos-module.nixosModules.default
    inputs.stylix.nixosModules.stylix
    ../../services/hydrodactyl
    ../../services/elytra
  ];

  # irealy need to fix ts
  stylix = {
    enable = true;
    icons = {
      package = pkgs.papirus-icon-theme;
      light = "Papirus";
      dark = "Papirus";
    };
    polarity = "dark";
    base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-soft.yaml";
    image = ../../assets/backgrounds/Mountain.png;
    cursor = {
      name = "Bibata-Modern-Classic";
      package = pkgs.bibata-cursors;
      size = 24;
    };
  };

  networking.nameservers = [
    "1.1.1.1"
    "8.8.8.8"
  ];

  # temp, move later
  users.users.cloudflared = {
    isSystemUser = true;
    group = "cloudflared";
  };
  users.groups.cloudflared = { };

  virtualisation.docker = {
    enable = true;
    daemon.settings = {
      dns = [
        "1.1.1.1"
        "8.8.8.8"
      ];
    };
  };

  sops.secrets."cloudflared-creds" = {
    owner = "cloudflared";
    group = "cloudflared";
  };

  sops.secrets.playit-agent = {
    key = "playit-agent";
  };

  services.playit = {
    enable = true;
    secretPath = config.sops.secrets.playit-agent.path;
  };

  services.cloudflared = {
    enable = true;
    tunnels."6c4fc55b-bc76-48de-98d8-c27dfb21c7d3" = {
      credentialsFile = config.sops.secrets."cloudflared-creds".path;
      ingress = {
        "panel.toadhog.com" = "http://127.0.0.1:80";
        "n1.toadhog.com" = "http://127.0.0.1:8443";
      };
      default = "http_status:404";
    };
  };

  systemd.services."cloudflared-tunnel-6c4fc55b-bc76-48de-98d8-c27dfb21c7d3".serviceConfig = {
    DynamicUser = lib.mkForce false;
    User = "cloudflared";
    Group = "cloudflared";
  };

  users.users.goofy.extraGroups = [ "docker" ];

  services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    user = "syncthing";
    dataDir = "/var/lib/syncthing";
    configDir = "/var/lib/syncthing/.config/syncthing";

    overrideDevices = false;
    overrideFolders = false;

    settings = {
      devices = {
        "gaming-laptop".id = "27W2KKA-HYTOCQP-KQJE6RS-R4QKETM-YV3NCYV-ZW6OXJU-OQAA3JE-PECP4AS";
        "goofy".id = "HTSKTFZ-2IPL5IN-6TVD54T-AFVNJO2-CU2S2VZ-MEVAL74-G6GGY2O-EL7QYQN";
      };

      folders."gothic1-saves" = {
        path = "/var/lib/syncthing/gothic1-saves";
        devices = [
          "gaming-laptop"
          "goofy"
        ];
        versioning = {
          type = "staggered";
          params.maxAge = "2592000";
        };
      };
    };

    guiAddress = "0.0.0:8384";
  };

  networking.firewall.allowedTCPPorts = [ 8384 ];

}

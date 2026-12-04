{ ... }: {
  services.kanshi = {
    enable = true;
    systemdTarget = "river-session.target";
    settings = [
      {
        profile.name = "desktop";
        profile.outputs = [
          {
            criteria = "Shenzhen KTC Technology Group H24T7 0x00000001";
            mode = "2560x1440@180Hz";
            position = "0,0";
            scale = 1.0;
            adaptiveSync = false;
          }
          {
            criteria = "ViewSonic Corporation VX2458 Series VFA201701981";
            mode = "1920x1080@60Hz";
            position = "-1920,0";
            scale = 1.0;
            adaptiveSync = false;
          }
        ];
      }
    ];
  };
}

{ lib, pkgs, ... }:

{
  programs.hyprland.enable = true;
  programs.niri.enable = true;

  environment.sessionVariables = {
  XDG_CURRENT_DESKTOP = "niri";
  XDG_SESSION_TYPE = "wayland";
  XDG_DATA_DIRS = [
    "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
    "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
  ];
  };

    xdg.portal = {
      enable = true;
      wlr.enable = true;
      xdgOpenUsePortal = false;
      extraPortals = with pkgs; [
        xdg-desktop-portal-wlr
        xdg-desktop-portal-gtk
      ];
      config = {
        niri.default = lib.mkForce ["gtk"];
        common.default = ["gtk"];
      };
    };

  age.secrets.openrouter-api-key = {
    file = ../../secrets/openrouter-api-key.age;
    owner = "zack";
  };

  age.secrets.deepgram-api-key = {
    file = ../../secrets/deepgram-api-key.age;
    owner = "zack";
  };

  #Allows for cross compiling
  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

    services.gvfs.enable = true;
    services.udisks2.enable = true;

    security.polkit.enable = true;
}

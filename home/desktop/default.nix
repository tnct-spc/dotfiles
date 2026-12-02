{ pkgs, ... }:
{
  imports = [
    ./clipse.nix
    ./dunst.nix
    ./fuzzel.nix
    ./hyprwhspr.nix
    ./hyprlock.nix
    ./input-method.nix
    ./kitty.nix
    ./niri
    ./obs-studio.nix
    ./theme.nix
    ./wallpaper_random.nix
    ./waybar
    ./wleave.nix
    ./xremap.nix
    ./zen-browser.nix
  ];

  home.packages = with pkgs; [
    pavucontrol
    xdg-utils
    playerctl
    pamixer
    brightnessctl
    wl-clipboard
    nautilus
    ripdrag
    slurp
    wf-recorder
    wf-recorder-toggle
    chromium
  ];

  services = {
    kdeconnect = {
      enable = true;
      package = pkgs.kdePackages.kdeconnect-kde;
      indicator = true;
    };
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = "zen-beta.desktop";
      "x-scheme-handler/http" = "zen-beta.desktop";
      "x-scheme-handler/https" = "zen-beta.desktop";
      "x-scheme-handler/about" = "zen-beta.desktop";
      "x-scheme-handler/unknown" = "zen-beta.desktop";
    };
  };

  xdg.portal = {
    enable = true;
    config = {
      common.default = [ "gnome" ];
    };
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome
    ];
  };
}

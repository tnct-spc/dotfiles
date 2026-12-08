{
  inputs,
  lib,
  pkgs,
  ...
}:
let
  hyprwhspr = inputs.hyprwhspr.packages.${pkgs.stdenv.hostPlatform.system}.default.override {
    backends = {
      rest-api = {
        description = "a REST API endpoint";
        runtime = null;
        python = ps: [ ps.requests ];
        wrapperArgs = [ ];
      };
    };
    extraBackends = [ "rest-api" ];
  };
in
{
  home.packages = [
    hyprwhspr
    pkgs.speech-cpp
  ];

  xdg.configFile."hyprwhspr/config.json".text = builtins.toJSON {
    transcription_backend = "rest-api";
    rest_endpoint_url = "http://127.0.0.1:27831/v1/audio/transcriptions";
    rest_timeout = 90;
    language = "ja";
    external_bindings = true;
    recording_mode = "toggle";
  };

  systemd.user.services.hyprwhspr = {
    Unit = {
      Description = "hyprwhspr speech-to-text";
      After = [
        "graphical-session.target"
        "pipewire.service"
        "wireplumber.service"
      ];
      Wants = [
        "pipewire.service"
        "wireplumber.service"
      ];
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = lib.getExe hyprwhspr;
      Restart = "on-failure";
      RestartSec = 2;
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}

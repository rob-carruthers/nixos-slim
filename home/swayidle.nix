{ lib, pkgs, ... }:

{
  services.swayidle = {
    enable = true;
    timeouts = [
      {
        timeout = 300;
        command = "${lib.getExe pkgs.wlopm} --off '*'";
        resumeCommand = "${lib.getExe pkgs.wlopm} --on '*'";
      }
    ];
  };

  systemd.user.services.swayidle.Unit = {
    ConditionEnvironment = "WAYLAND_DISPLAY";
    StartLimitIntervalSec = 0;
  };
}

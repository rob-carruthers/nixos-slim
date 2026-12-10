{ pkgs, ... }:

{
  systemd.user.services.nix-updates-check = {
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "%h/code/nixos-slim/scripts/check-updates.bash";
      Nice = 19;
      IOSchedulingClass = "idle";
    };
    path = [
      pkgs.bash
      pkgs.curl
      pkgs.nix
      pkgs.git
      pkgs.gnugrep
      pkgs.coreutils
    ];
  };

  systemd.user.timers.nix-updates-check = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "hourly";
      Persistent = true;
    };
  };
}

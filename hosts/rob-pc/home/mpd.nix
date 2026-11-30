{ pkgs, ... }:

{
  services.mpd = {
    enable = true;
    musicDirectory = "/mnt/data.disk/Music";

    network.listenAddress = "any";
    network.port = 6600;

    extraConfig = ''
      zeroconf_enabled		"yes"

      audio_output {
          type "pipewire"
          name "PipeWire Output"
      }

    '';
  };

  home.packages = [
    pkgs.cantata
    pkgs.mpc
  ];
}

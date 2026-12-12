{ lib, pkgs, ... }:

let
  rebootItem = pkgs.makeDesktopItem {
    name = "reboot";
    desktopName = "Reboot";
    exec = "systemctl reboot";
    icon = "system-reboot";
  };
  shutdownItem = pkgs.makeDesktopItem {
    name = "shutdown";
    desktopName = "Shut Down";
    exec = "systemctl poweroff";
    icon = "system-shutdown";
  };
  logoutItem = pkgs.makeDesktopItem {
    name = "logout";
    desktopName = "Log Out";
    exec = "labwc --exit";
    icon = "system-log-out";
  };
in
{
  # remove the home.file."Desktop/..." entries; this replaces them
  home.activation.desktopLaunchers = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p "$HOME/Desktop"
    for pair in "shutdown:${shutdownItem}" "logout:${logoutItem}" "reboot:${rebootItem}"; do
      name="''${pair%%:*}"; pkg="''${pair#*:}"
      dest="$HOME/Desktop/$name.desktop"
      rm -f "$dest"
      ${pkgs.coreutils}/bin/install -m 755 "$pkg/share/applications/$name.desktop" "$dest"
      ${pkgs.glib}/bin/gio set "$dest" metadata::trusted true || true
    done
  '';

  xfconf.settings = {
    xfce4-desktop = {
      "desktop-icons/file-icons/show-trash" = false;
      "desktop-icons/file-icons/show-removable" = false;
      "desktop-icons/file-icons/show-filesystem" = false;
    };
  };

}

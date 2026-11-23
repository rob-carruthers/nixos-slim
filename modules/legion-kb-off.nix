{ pkgs, ... }:

let
  legion-kb-off =
    pkgs.writers.writePython3Bin "legion-kb-off"
      {
        libraries = [ pkgs.python3Packages.hidapi ];
      }
      ''
        import hid

        VENDOR_ID = 0x048d
        PRODUCT_ID = 0xc975
        # 33-byte payload: report 0xcc, cmd 0x16, static 0x01,
        # speed 1, brightness 1, RGB=0
        PAYLOAD = [0xcc, 0x16, 0x01, 0x01, 0x01] + [0x00] * 28

        for dev in hid.enumerate(VENDOR_ID, PRODUCT_ID):
            if dev["interface_number"] == 0:
                h = hid.device()
                h.open_path(dev["path"])
                h.send_feature_report(PAYLOAD)
                h.close()
      '';
in
{
  environment.systemPackages = [ legion-kb-off ];

  services.udev.extraRules = ''
    SUBSYSTEM=="usb", ATTR{idVendor}=="048d", ATTR{idProduct}=="c975", MODE="0666"
  '';

  systemd.user.services.legion-kb-rgb-off = {
    description = "Turn off Lenovo Legion keyboard RGB at login";
    wantedBy = [ "default.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${legion-kb-off}/bin/legion-kb-off";
    };
  };
}

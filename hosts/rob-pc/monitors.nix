{ pkgs, ... }:

let
  monitorsXml = pkgs.writeText "gdm-monitors.xml" ''
    <monitors version="2">
      <configuration>
        <logicalmonitor>
          <x>0</x>
          <y>0</y>
          <scale>1</scale>
          <primary>yes</primary>
          <monitor>
            <monitorspec>
              <connector>HDMI-1</connector>
              <vendor>SAM</vendor>
              <product>LS34A650U</product>
              <serial>H4ZT401747</serial>
            </monitorspec>
            <mode>
              <width>3440</width>
              <height>1440</height>
              <rate>99.982002</rate>
            </mode>
          </monitor>
        </logicalmonitor>
      </configuration>
    </monitors>
  '';
in
{
  environment.etc."xdg/monitors.xml".source = monitorsXml;
}

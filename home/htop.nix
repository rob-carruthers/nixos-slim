{ config, ... }:

{
  programs.htop = {
    enable = true;

    settings =
      with config.lib.htop;
      {
        fields = [
          0
          48
          17
          18
          38
          39
          40
          2
          46
          47
          49
          1
        ];

        hide_kernel_threads = 1;
        hide_userland_threads = 1;

        show_cpu_frequency = 1;
        show_cpu_temperature = 1;
      }
      // leftMeters [
        (bar "LeftCPUs2")
        (bar "Memory")
        (bar "Swap")
        (text "DiskIO")
        (text "NetworkIO")
      ]
      // rightMeters [
        (bar "RightCPUs2")
        (text "Tasks")
        (text "LoadAverage")
        (text "Uptime")
      ];
  };
}

{
  services.kanshi = {
    enable = true;
    settings = [
      {
        output = {
          criteria = "Samsung Electric Company LS34A650U H4ZT401747";
          alias = "SAMSUNG";
          mode = "3440x1440@99.982002";
        };
      }
      {
        profile = {
          name = "default";
          outputs = [
            {
              criteria = "$SAMSUNG";
              status = "enable";
            }
          ];
        };
      }
    ];
  };
}

{
  programs.lazygit = {
    enable = true;
    settings = {
      git.merging.args = "--no-ff";
      gui.mouseEvents = false;
      os.editPreset = "helix (hx)";
    };
  };
}

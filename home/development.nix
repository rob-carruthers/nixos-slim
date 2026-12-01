{ pkgs, ... }:

let
  supercollider = pkgs.symlinkJoin {
    name = "supercollider-pw-jack";
    paths = [ pkgs.supercollider ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      for b in sclang scsynth scide; do
        if [ -e $out/bin/$b ]; then
          rm $out/bin/$b
          makeWrapper ${pkgs.pipewire.jack}/bin/pw-jack $out/bin/$b \
            --add-flags ${pkgs.supercollider}/bin/$b
        fi
      done
    '';
  };
in
{
  home.packages = [
    pkgs.git
    pkgs.lazygit
    pkgs.nil
    pkgs.nixfmt
    supercollider
    pkgs.uv
  ];
}

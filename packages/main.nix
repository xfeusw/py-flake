{ pkgs, ... }:
pkgs.python3Packages.buildPythonApplication rec {
  pname = "";
  version = "0.0.1";
  pyproject = false;

  propagatedBuildInputs = with pkgs.python3Packages; [
    playerctl
    pandas
    requests
    syncedlyrics
    pillow
    pygobject3
  ];

  dontUnpack = true;
  installPhase = ''
    install -Dm755 "${./${pname}}" "$out/bin/${pname}"
  '';
}

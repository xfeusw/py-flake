{ pkgs, ... }:
let
  file = ../src/main.py;
in
pkgs.stdenv.mkDerivation {
  pname = "main";
  version = "0.1.0";
  src = file;

  dontUnpack = true;

  propagatedBuildInputs = [
    (pkgs.python3.withPackages (
      pythonPackages: with pythonPackages; [
        # some dep
      ]
    ))
  ];

  installPhase = ''
    mkdir -p $out/bin
    cp ${file} $out/bin/main
    chmod +x $out/bin/main
  '';

  patchShebangs = true;

  meta.mainProgram = "main";
}

{
  config,
  lib,
  ...
}:
let
  cfg = config.services.py-flake;

  service = lib.mkIf cfg.enable {
    systemd.services.py-flake = {
      description = "py-flake";
      script = "$out/bin/my-script";
      wantedBy = [ "multi-user.target" ];
    };
  };

in
{
  options = with lib; {
    services.py-flake = {
      enable = mkEnableOption ''
        py-flake
      '';
    };
  };

  config = lib.mkMerge [
    service
  ];
}

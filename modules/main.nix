{
  config,
  pkgs,
  ...
}:
let
  inherit (pkgs) lib;

  manifest = lib.importTOML ../pyproject.toml;

  cfg = config.services."${manifest.name}";

  service = lib.mkIf cfg.enable {
    users.users.${cfg.user} = {
      description = "py-flake user";
      isSystemUser = true;
      inherit (cfg) group;
    };

    users.groups.${cfg.group} = { };

    systemd.services."${manifest.name}" = {
      description = "${manifest.description}";

      environment = {
        # Env variables
      };

      serviceConfig = {
        User = cfg.user;
        Group = cfg.group;
        Restart = "always";
        ExecStart = "${lib.getExe cfg.package}";
        StateDirectory = cfg.user;
      };
    };
  };

in
{
  options = with lib; {
    services.${manifest.name} = {
      enable = mkEnableOption ''
        ${manifest.description}
      '';

      user = mkOption {
        type = types.str;
        default = "py-flake";
        description = "User for running system + accessing keys";
      };

      group = mkOption {
        type = types.str;
        default = "py-flake";
        description = "Group for running system + accessing keys";
      };

      package = mkOption {
        type = types.package;
        default = main;
        description = ''
          Packaged main script
        '';
      };
    };
  };

  config = lib.mkMerge [
    service
  ];
}

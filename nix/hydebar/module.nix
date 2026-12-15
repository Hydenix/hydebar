{ self, ... }:
let
  module =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.hydenix.extensions.hydebar;
      allowUnfree = pkgs.config.allowUnfree or false;
    in
    {
      options.hydenix.extensions.hydebar = {
        enable = lib.mkEnableOption "hydebar status bar";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
          defaultText = lib.literalExpression "hydenix-hydebar.packages.\${system}.default";
          description = "The package to install from.";
        };
        installNotificationService = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Install hydebar's D-Bus service file so hydebar owns org.freedesktop.Notifications.";
        };
      };

      config = lib.mkIf cfg.enable {
        home.packages = [ cfg.package ];
        # Provides the org.freedesktop.Notifications bus name.
        xdg.dataFile."dbus-1/services/org.freedesktop.Notifications.service" = lib.mkIf cfg.installNotificationService {
          source = "${cfg.package}/share/dbus-1/services/org.freedesktop.Notifications.service";
        };
      };
    };
in
{
  flake = {
    modules.homeManager.hydebar = module;
    homeModules.default = module;
  };
}

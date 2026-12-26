{ inputs, ... }:
{
  flake.nixosModules.core =
    { config, pkgs, ... }:
    let
      inherit (config.preferences.system) user;
    in
    {
      imports = [ inputs.luciole.nixosModules.default ];

      programs.luciole.enable = true;

      environment.systemPackages = with pkgs; [
        zenity
      ];

      hjem.extraModules = [ inputs.luciole.hjemModules.default ];

      hjem.users.${user}.programs.luciole = {
        enable = true;

        settings = {
          browser.corner_radius_scale = 0.75;
        };
      };

      xdg.mime.defaultApplications."inode/directory" = "dev.noctalia.luciole.desktop";

      preferences.binds."Mod+X".command = "luciole";

      preferences.persist.home = {
        directories = [
          ".config/luciole"
          ".local/state/luciole"
          ".config/gtk-3.0"
        ];
      };
    };
}

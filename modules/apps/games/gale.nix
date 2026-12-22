{
  flake.nixosModules.core =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.gale ];

      preferences.persist.home.directories = [
        ".local/share/gale"
        ".local/share/com.kesomannen.gale"
      ];
    };
}

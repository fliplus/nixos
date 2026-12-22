{
  flake.nixosModules.core =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.heroic ];

      preferences.persist.home.directories = [ ".config/heroic" ];
    };
}

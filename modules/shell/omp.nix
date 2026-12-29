{
  flake.nixosModules.core =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        omp
      ];

      preferences.persist.home.directories = [ ".omp" ];
    };
}

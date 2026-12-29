{
  flake.nixosModules.core =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        codex
      ];

      preferences.persist.home.directories = [ ".codex" ];
    };
}

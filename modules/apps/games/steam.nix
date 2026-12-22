{
  flake.nixosModules.core =
    { pkgs, ... }:
    {
      programs.steam = {
        enable = true;
        package = pkgs.steamWithMillennium;
        extraCompatPackages = with pkgs; [
          proton-cachyos-bin_edge
        ];
      };

      preferences.persist.home.directories = [
        ".local/share/Steam"
        ".steam"
        ".config/millennium"
        ".local/share/millennium"

        ".local/share/Terraria"
        ".config/StardewValley"
      ];
    };
}

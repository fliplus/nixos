{ inputs, ... }:
{
  flake.nixosModules.core =
    { pkgs, ... }:
    let
      pengvinDesktop = pkgs.makeDesktopItem {
        name = "pengvin";
        desktopName = "PengVIn";
        comment = "The penguin supremacy";
        keywords = [ "gta" ];
        exec = "pengvin gui";
        icon = "${inputs.pengvin}/assets/logo-light.svg";
        categories = [ "Game" ];
      };
    in
    {
      environment.systemPackages = [
        inputs.pengvin.packages.${pkgs.stdenv.hostPlatform.system}.default
        pengvinDesktop
      ];

      preferences.persist.home.directories = [
        ".config/PengVIn"
        ".local/share/PengVIn"
        ".local/state/PengVIn"
        ".cache/PengVIn"
      ];
    };
}

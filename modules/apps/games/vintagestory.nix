{
  flake.nixosModules.core =
    { pkgs, ... }:
    let
      vintagestory = pkgs.vintagestory.overrideAttrs {
        version = "1.22.0";
        src = pkgs.fetchurl {
          url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_1.22.0.tar.gz";
          hash = "sha256-c90Mb5hyL8StLFrKokAgER/u6l3jhhluP5ErgVs4geI=";
        };
      };
    in
    {
      environment.systemPackages = [ vintagestory ];

      preferences.persist.home.directories = [ ".config/VintagestoryData" ];
    };
}

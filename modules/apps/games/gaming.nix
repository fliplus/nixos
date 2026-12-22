{
  flake.nixosModules.core = {
    programs.gamemode.enable = true;
    programs.gamescope.enable = true;

    boot.kernelModules = [ "ntsync" ];

    preferences.persist.home.directories = [ ".cache/mesa_shader_cache" ];
  };
}

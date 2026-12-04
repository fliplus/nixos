{ inputs, lib, ... }:
{
  flake.nixosModules.core =
    { config, pkgs, ... }:
    {
      boot = {
        loader = {
          efi = {
            canTouchEfiVariables = true;
            efiSysMountPoint = "/boot";
          };

          limine = {
            enable = true;

            maxGenerations = 10;

            style.wallpapers = [ ];

            extraConfig = ''
              remember_last_entry: yes
            '';

            extraInstallCommands = ''
              ${lib.getExe pkgs.gnused} -i 's|^/+NixOS generations|/NixOS generations|' \
                ${config.boot.loader.efi.efiSysMountPoint}/limine/limine.conf
            '';
          };

          timeout = null;
        };

        supportedFilesystems = [ "ntfs" ];

        kernelPackages = pkgs.linuxPackages_cachyos;

        consoleLogLevel = 3;

        kernelParams = [
          "quiet"
          "rd.udev.log_level=3"
          "rd.systemd.show_status=auto"
        ]
        ++ lib.forEach config.preferences.monitors (
          monitor: "video=${monitor.name}:${monitor.resolution}@${toString monitor.refreshRate}"
        );

        zfs.package = pkgs.zfs_cachyos;

        plymouth = {
          enable = true;
          theme = "mac-style";
          themePackages = [ inputs.mac-style-plymouth.packages.${pkgs.stdenv.hostPlatform.system}.default ];
        };
      };
    };
}

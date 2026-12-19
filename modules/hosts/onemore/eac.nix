{ lib, ... }:
{
  flake.nixosModules.host-onemore =
    { config, pkgs, ... }:
    let
      eacCfg = config.specialisation.eac.configuration;
      eac = eacCfg.system.build.toplevel;
      hasEac = config.specialisation ? eac;
    in
    {
      chaotic.cachyos-eac.service.enable = true;

      specialisation.eac.configuration = {
        boot.kernelPackages = lib.mkForce pkgs.linuxPackages_cachyos-eac-bin;
        boot.kernelParams = [
          "lockdown=integrity"
          "module.sig_enforce=1"
          "iommu.passthrough=0"
          "intel_iommu=on"
          "sysctl.kernel.kexec_load_disabled=1"
        ];
        security.lsm = lib.mkForce [
          "landlock"
          "lockdown"
          "yama"
          "integrity"
          "bpf"
        ];
      };

      boot.loader.limine.additionalFiles = lib.mkIf hasEac {
        "EFI/cachyos-eac/systemd-bootx64.efi" =
          "${pkgs.systemd-boot-cachyos-signed}/systemd-bootx64.efi.signed";
        "EFI/cachyos-eac/kernel" = "${eac}/kernel";
        "EFI/cachyos-eac/initrd" = "${eac}/initrd";
        "loader/entries/eac.conf" = pkgs.writeText "eac.conf" ''
          title NixOS EAC
          linux /EFI/cachyos-eac/kernel
          initrd /EFI/cachyos-eac/initrd
          options init=${eac}/init ${toString eacCfg.boot.kernelParams}
        '';
      };

      boot.loader.limine.secureBoot.signAdditionalFiles.skip = lib.mkIf hasEac [
        "EFI/cachyos-eac/systemd-bootx64.efi"
        "EFI/cachyos-eac/kernel"
      ];

      preferences.persist.root = {
        directories = [ "/var/lib/easyanticheat_eos" ];
        files = [ "/usr/local/bin/easyanticheat_eos" ];
      };

      environment.shellAliases.eac-reboot = "sudo efibootmgr -n 0001 && systemctl reboot";
    };
}

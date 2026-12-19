{ lib, ... }:
{
  flake.nixosModules.core =
    { config, pkgs, ... }:
    let
      inherit (config.preferences.system) user;

      opacity = "0.80";

      noctalia = pkgs.writeText "opacity.toml" ''
        bar.default.background_opacity = ${opacity}
        notification.background_opacity = ${opacity}
        osd.background_opacity = ${opacity}
        shell.settings_window_translucent = true
        shell.panel.transparency_mode = "soft"
      '';

      ghostty = pkgs.writeText "opacity" ''
        background-opacity = ${opacity}
      '';

      toggleOpacity = pkgs.writeShellScriptBin "toggle-opacity" ''
        cd ~/.config
        if [ -e noctalia/opacity.toml ]; then
          rm noctalia/opacity.toml
          rm ghostty/opacity
          rm -f equibop/themes/discord-mica.css
        else
          cat ${noctalia} > noctalia/opacity.toml
          cat ${ghostty} > ghostty/opacity
          ln -sf ~/.cache/noctalia/discord-mica.css equibop/themes/discord-mica.css
        fi

        pkill -USR2 ghostty
      '';
    in
    {
      hjem.users.${user}.xdg.config.files."ghostty/config" = {
        value = {
          config-file = "?opacity";
        };
      };

      preferences.binds."Mod+Shift+G" = {
        command = lib.getExe toggleOpacity;
        repeat = false;
      };
    };
}

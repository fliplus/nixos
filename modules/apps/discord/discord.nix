{
  flake.nixosModules.core =
    { config, pkgs, ... }:
    let
      inherit (config.preferences.system) user;
    in
    {
      environment.systemPackages = with pkgs; [
        equibop
      ];

      hjem.users.${user}.programs.noctalia.settings = {
        theme.templates.user.equibop = {
          input_path = "${./discord-mica.css}";
          output_path = "$XDG_CACHE_HOME/noctalia/discord-mica.css";
        };
      };

      preferences.binds = {
        "Mod+D".command = "equibop";
        "Mod+M".command = "equibop --toggle-mic";
        "Mod+Shift+M".command = "equibop --toggle-deafen";
      };

      preferences.persist.home.directories = [ ".config/equibop" ];
    };
}

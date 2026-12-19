{ lib, ... }:
{
  flake.nixosModules.core =
    { pkgs, ... }:
    let
      pauseWindow = pkgs.writeShellApplication {
        name = "pause-window";
        runtimeInputs = with pkgs; [ jq ];
        text = ''
          PID=$(umbriel focused-window --json | jq -r '.pid')
          STATE=$(awk '/^State:/ { print $2 }' "/proc/$PID/status")

          if [ "$STATE" = "T" ]; then
            kill -CONT "$PID"
          else
            kill -STOP "$PID"
          fi
        '';
      };
    in
    {
      preferences.binds."Mod+Ctrl+X" = {
        command = lib.getExe pauseWindow;
        repeat = false;
      };
    };
}

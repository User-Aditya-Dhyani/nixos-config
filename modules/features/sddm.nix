{ inputs, ... }:
{

  flake.nixosModules.sddm =
    { pkgs, ... }:
    {
      imports = [ inputs.qylock.nixosModules.default ];

      services.displayManager.sddm = {
        enable = true;
        wayland.enable = true;

        extraPackages = with pkgs; [
          bibata-cursors-translucent
        ];

        settings = {
          Theme = {
            CursorTheme = "Bibata-Modern-Ice";
            CursorSize = 16;
          };
        };
      };

      programs.qylock = {
        enable = true;
        theme = "nier-automata";
        # sddm.enable = true; #default
        quickshell.enable = false;

        themeOptions = {
          terraria.backgroundMode = "time";
          Genshin.backgroundMode = "time";
          clockwork.orbital = {
            thememode = "dark";
            enableWindup = true;
          };
          osu.gameMode = "menu";
        };
      };

      environment.systemPackages = with pkgs; [
        bibata-cursors
      ];
    };

}

{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.features.terminal.ghostty;
in
{
  options.features.terminal.ghostty = {
    enable = lib.mkEnableOption "Ghostty terminal emulator";
  };

  config = lib.mkIf cfg.enable {
    # Home-manager configuration for user james
    home-manager.users.james = {
      programs.ghostty = {
        enable = true;
        enableZshIntegration = true;
        settings = {
          keybind = [
            "alt+one=unbind"
            "alt+two=unbind"
            "alt+three=unbind"
            "alt+four=unbind"
            "alt+five=unbind"
            "alt+six=unbind"
            "alt+seven=unbind"
            "alt+eight=unbind"
            "alt+nine=unbind"
            "shift+enter=text:\\n"
          ];
          font-family = "Berkeley Mono";
          # light:/dark: with two different names (not a bare name, nor the
          # same name twice) so Ghostty tracks the system scheme; otherwise it
          # always answers DSR 996 with "light", which zellij relays and omp
          # then renders its light theme.
          theme = "light:Ayu Light,dark:noctalia";
        };
        themes.noctalia = {
          palette = [
            "0=#15161e"
            "1=#f7768e"
            "2=#9ece6a"
            "3=#e0af68"
            "4=#7aa2f7"
            "5=#bb9af7"
            "6=#7dcfff"
            "7=#a9b1d6"
            "8=#414868"
            "9=#f7768e"
            "10=#9ece6a"
            "11=#e0af68"
            "12=#7aa2f7"
            "13=#bb9af7"
            "14=#7dcfff"
            "15=#c0caf5"
          ];
          background = "#1a1b26";
          foreground = "#c0caf5";
          cursor-color = "#c0caf5";
          cursor-text = "#1a1b26";
          selection-background = "#283457";
          selection-foreground = "#c0caf5";
        };
      };
    };
  };
}

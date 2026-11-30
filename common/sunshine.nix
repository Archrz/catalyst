{
  config,
  pkgs,
  username,
  ...
}:
let
  steam = "${config.programs.steam.package}/bin/steam";

  tv-display = pkgs.writeShellApplication {
    name = "tv-display";
    runtimeInputs = [
      config.programs.mango.package
      pkgs.wlr-randr
    ];
    text = ''
      case "$1" in
        on)
          mmsg dispatch create_virtual_output
          sleep 1
          virtual=$(mmsg get all-monitors | grep -oE 'HEADLESS-[0-9]+' | head -1)
          wlr-randr \
            --output "$virtual" --custom-mode "$SUNSHINE_CLIENT_WIDTH"x"$SUNSHINE_CLIENT_HEIGHT"@"$SUNSHINE_CLIENT_FPS"Hz \
            --output HDMI-A-1 --off
          ;;
        off)
          wlr-randr --output HDMI-A-1 --on --mode 3440x1440@174.962Hz --pos 0,0
          mmsg dispatch destroy_all_virtual_output
          ;;
      esac
    '';
  };
in
{
  services.sunshine = {
    enable = true;
    package = pkgs.sunshine.override { cudaSupport = true; };
    autoStart = false;
    capSysAdmin = true;
    openFirewall = true;

    applications.apps = [
      {
        name = "Desktop";
        image-path = "desktop.png";
      }
      {
        name = "Steam Big Picture";
        image-path = "steam.png";
        prep-cmd = [
          {
            do = "${tv-display}/bin/tv-display on";
            undo = "${tv-display}/bin/tv-display off";
          }
          {
            do = "";
            undo = "setsid ${steam} steam://close/bigpicture";
          }
        ];
        detached = [ "setsid ${steam} steam://open/bigpicture" ];
      }
    ];
  };

  home-manager.users.${username}.xdg.desktopEntries."dev.lizardbyte.app.Sunshine" = {
    name = "Sunshine";
    comment = "Self-hosted game stream host for Moonlight";
    icon = "dev.lizardbyte.app.Sunshine";
    exec = "systemctl --user start sunshine";
  };
}

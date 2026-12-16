{ config, variables, ... }:
{
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;
  };

  system.activationScripts.diff = ''
    ${config.nix.package}/bin/nix store diff-closures /run/current-system "$systemConfig"
  '';

  time.timeZone = variables.timeZone;
  console.keyMap = variables.consoleKeyMap;
  system.stateVersion = "23.11";

  hardware = {
    graphics.enable = true;
    bluetooth.enable = true;
    enableRedistributableFirmware = true;
  };
}

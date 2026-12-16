# Aliases for fish.
host:
let
  flake = "~/catalyst#${host}";
in
{
  sv = "sudo nvim";
  v = "nvim";
  z = "zeditor";
  o = "openstack";
  ".." = "cd ..";
  c = "clear";
  fr = "sudo nixos-rebuild switch --flake ${flake}";
  fu = "nix flake update --flake ~/catalyst && fr";
  fb = "nixos-rebuild build --flake ${flake}";
}

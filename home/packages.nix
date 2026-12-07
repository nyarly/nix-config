{
  lib,
  pkgs,
  unstable,
}:
let
  binScripts = lib.filterAttrs (n: v: lib.isDerivation v) (pkgs.callPackage ./binScripts.nix { });
in
with pkgs;
[
  # The modern shell
  procs
  kalker
  biff
  wrkflw
  acli
  rofi-taskwarrior
  confit

  fasd
  illum # should be made a service
  inetutils
  man-pages
  moreutils
  rdap # replaces whois
  nftables
  wmctrl
  xmessage
  playerctl

  signal-desktop
  # XXX signal should go to

  gist
  codeowners

  trivy
  docker
  docker-compose
  bind # for dig

  gucharmap
  meld
  nitrogen
  shutter
  cachix
  nix-update

  # bruno # -> devShells
  # pandoc -> devShells/neovim
  # mark -> devShells

]
++ (builtins.attrValues binScripts)

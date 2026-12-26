# Home modules for one host: profiles/common plus the profile set in its meta.nix.
# Inside each, darwin/ hm/ nixos/ hold platform-only programs; the rest is for every platform.
{
  self,
  hostMeta,
  platform, # "darwin" | "hm" | "nixos"
}: let
  auto = import (self + "/lib/auto-import.nix") {inherit self;};
  platforms = ["darwin" "hm" "nixos"];
  profiles = ["desktop" "server"];
  profile = hostMeta.profile or (throw "meta.nix must set profile to one of: ${toString profiles}");
  load = name: let
    dir = self + "/home/profiles/${name}";
    platformDir = dir + "/${platform}";
  in
    auto.importsFromTreeWith dir {excludeDirs = platforms;}
    ++ (
      if builtins.pathExists platformDir
      then auto.importsFromTree platformDir
      else []
    );
in
  if builtins.elem profile profiles
  then load "common" ++ load profile
  else throw "Unknown profile \"${profile}\" in meta.nix; expected one of: ${toString profiles}"

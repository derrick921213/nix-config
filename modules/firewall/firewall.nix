{
  config,
  lib,
  hostMeta,
  ...
}: let
  tags = hostMeta.firewall-tags or [];
  hasTag = tag: builtins.elem tag tags;
in {
  networking.firewall = {
    enable = true;
    # Machine-specific bridges (e.g. docker compose br-xxxx) go in meta.trustedInterfaces.
    trustedInterfaces = ["docker0"] ++ (hostMeta.trustedInterfaces or []);
    allowedTCPPorts = lib.mkMerge [
      (lib.mkIf (hasTag "web") [80 443])
      (lib.mkIf (hasTag "minecraft") [25565])
      (lib.mkIf (hasTag "ssh") [22])
      (lib.mkIf (hasTag "maygod") [8373])
      (lib.mkIf (hasTag "npm") [81])
      (lib.mkIf (hasTag "localsend") [53317])
      (lib.mkIf (hasTag "vnc") [5900])
    ];
    checkReversePath = "loose";
    # 根據標籤自動開啟 UDP 埠口
    allowedUDPPorts = lib.mkMerge [
      (lib.mkIf (hasTag "dns") [53])
    ];
  };
}

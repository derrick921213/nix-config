{
  config,
  pkgs,
  user,
  hostMeta,
  ...
}: {
  # configLink "common/btop/btop.conf": source for a file or folder in /config.
  # With repoPath in meta.nix it is a live, writable link into the checkout;
  # without it, a read-only copy in the store (works on hosts with no checkout).
  _module.args.configLink = path:
    if hostMeta ? repoPath
    then config.lib.file.mkOutOfStoreSymlink "${hostMeta.repoPath}/config/${path}"
    else ../../config + "/${path}";

  home.stateVersion = "25.11";
  home.username = user;
  home.homeDirectory =
    if pkgs.stdenv.hostPlatform.isDarwin
    then "/Users/${user}"
    else "/home/${user}";
}

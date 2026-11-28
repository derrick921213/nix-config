{
  pkgs,
  self,
  user,
  ...
}: {
  home.stateVersion = "25.11";
  home.username = user;
  home.homeDirectory =
    if pkgs.stdenv.hostPlatform.isDarwin
    then "/Users/${user}"
    else "/home/${user}";
  imports = [
    (self + "/home/programs")
  ];
}

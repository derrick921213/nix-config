{self, ...}: {
  system = "aarch64-darwin";
  user = "derrick";
  profile = "desktop";
  repoPath = "/Users/derrick/Documents/Program/Nix/nix-config";
  extraModules = [
    (self + "/modules/darwin/nix/determinate.nix")
    (self + "/modules/darwin/homebrew/existing.nix")
    (self + "/modules/darwin/security/touch-id.nix")
    (self + "/modules/darwin/desktop/dock.nix")
    (self + "/modules/darwin/desktop/finder.nix")
    (self + "/modules/darwin/desktop/input.nix")
  ];
}

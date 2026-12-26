# Macs with their own Homebrew: additive only, never removes or upgrades.
# Do not combine with declarative.nix (its autoMigrate deletes the existing Homebrew repository).
{...}: {
  homebrew = {
    enable = true;
    onActivation = {
      cleanup = "none";
      autoUpdate = false;
      upgrade = false;
    };
  };
}

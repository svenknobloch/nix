{ inputs, ... }:
{
  # Enable flakes and the modern nix CLI.
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Automatically deduplicate identical files in the Nix store.
  nix.optimise.automatic = true;

  # Allow unfree packages across system and Home Manager (useGlobalPkgs = true).
  nixpkgs.config.allowUnfree = true;

  # Record the Git commit hash in `darwin-version`.
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

  # Shared system-wide Nix packages.
  environment.systemPackages = [ ];
}

{ username, ... }:
{
  # Add Cargo's user install directory (`~/.cargo/bin`) to PATH.
  environment.systemPath = [ "/Users/${username}/.cargo/bin" ];

  programs.zsh = {
    enable = true;

    # Convenience aliases for managing this flake from ~/src/nix.
    # `darwin-rebuild` automatically selects darwinConfigurations.<LocalHostName>.
    interactiveShellInit = ''
      alias nix-switch='sudo darwin-rebuild switch --flake ~/src/nix'
      alias nix-build='darwin-rebuild build --flake ~/src/nix'
      alias nix-check='nix flake check ~/src/nix'
      alias nix-update='nix flake update --flake ~/src/nix'
    '';
  };
}

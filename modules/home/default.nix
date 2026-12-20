{
  config,
  username,
  homeStateVersion,
  ...
}:
{
  imports = [
    ./zed.nix
    ./ai-tools.nix
    ./git.nix
  ];

  # Default helper for editable config files: creates an out-of-store symlink
  # pointing directly into ~/src/nix/config/<relPath> so tools can edit files
  # in place and changes are tracked immediately by jj/Git.
  _module.args.mkConfigSymlink =
    relPath:
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/src/nix/config/${relPath}";

  home = {
    inherit username;
    homeDirectory = "/Users/${username}";
    stateVersion = homeStateVersion;
  };

  xdg.enable = true;
  programs.home-manager.enable = true;
}

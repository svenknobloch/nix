{
  inputs,
  nix-darwin,
  home-manager,
  nixpkgs,
}:
{
  hostname,
  username,
  system ? "aarch64-darwin",
  stateVersion ? 6,
  homeStateVersion ? "26.05",
  extraDarwinModules ? [ ],
  extraHomeModules ? [ ],
}:
let
  inherit (nixpkgs) lib;
  hostDarwinPath = ../hosts/${hostname}/default.nix;
  hostHomePath = ../hosts/${hostname}/home.nix;
in
nix-darwin.lib.darwinSystem {
  specialArgs = {
    inherit
      inputs
      hostname
      username
      system
      homeStateVersion
      ;
  };

  modules =
    [
      # Host identity and platform basics
      {
        nixpkgs.hostPlatform = system;
        system.primaryUser = username;
        system.stateVersion = stateVersion;

        networking.hostName = lib.mkDefault hostname;
        networking.localHostName = lib.mkDefault hostname;

        users.users.${username} = {
          name = username;
          home = "/Users/${username}";
        };
      }

      # Shared macOS system configuration
      ../modules/darwin

      # Home Manager integration
      home-manager.darwinModules.home-manager
      {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          backupFileExtension = "hm-backup";
          extraSpecialArgs = {
            inherit
              inputs
              hostname
              username
              homeStateVersion
              ;
          };
          users.${username}.imports =
            [ ../modules/home ]
            ++ lib.optional (builtins.pathExists hostHomePath) hostHomePath
            ++ extraHomeModules;
        };
      }
    ]
    ++ lib.optional (builtins.pathExists hostDarwinPath) hostDarwinPath
    ++ extraDarwinModules;
}

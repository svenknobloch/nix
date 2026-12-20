{
  config,
  lib,
  ...
}:
let
  gitConfigDir = "${config.xdg.configHome}/git";
in
{
  # Installed as writable regular files (rather than symlinked through /nix/store
  # via xdg.configFile) so sandboxed git/jj only need `--add-dir ~/.config/git`
  # with no dependency on /nix/store or the local flake repo path.
  home.activation.copyGitConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p "${gitConfigDir}"
    run rm -f "${gitConfigDir}/config" "${gitConfigDir}/ignore"
    run install -m 644 "${../../config/git/config}" "${gitConfigDir}/config"
    run install -m 644 "${../../config/git/ignore}" "${gitConfigDir}/ignore"
  '';
}

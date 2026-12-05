{ mkConfigSymlink, ... }:
{
  xdg.configFile."zed/settings.json".source = mkConfigSymlink "zed/settings.json";
}

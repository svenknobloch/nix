{ mkConfigSymlink, ... }:
{
  # Manage only non-secret, declarative AI tool settings via editable symlinks.
  # Credentials, OAuth tokens, sessions, and local state remain unmanaged.
  home.file = {
    ".claude/settings.json".source = mkConfigSymlink "claude/settings.json";
    ".gemini/settings.json".source = mkConfigSymlink "gemini/settings.json";
    ".gemini/antigravity-acp/settings.json".source =
      mkConfigSymlink "gemini/antigravity-acp/settings.json";
  };
}

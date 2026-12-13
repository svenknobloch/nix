{ mkConfigSymlink, ... }:
{
  # Manage only non-secret, declarative AI tool settings via editable symlinks.
  # Credentials, OAuth tokens, sessions, and local state remain unmanaged.
  home.file = {
    ".claude/settings.json".source = mkConfigSymlink "claude/settings.json";
    ".claude/rules".source = mkConfigSymlink "agents/rules";
    ".gemini/settings.json".source = mkConfigSymlink "gemini/settings.json";
    ".gemini/config/rules".source = mkConfigSymlink "agents/rules";
    ".gemini/antigravity-acp/settings.json".source =
      mkConfigSymlink "gemini/antigravity-acp/settings.json";
  };
}

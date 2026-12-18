{
  homebrew = {
    enable = true;
    enableZshIntegration = true;

    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "zap";
    };

    taps = [ ];

    # Kept in Homebrew (/opt/homebrew/bin) rather than nixpkgs so sandboxed
    # tools (e.g. Zed's Antigravity Seatbelt sandbox) can access them cleanly.
    brews = [
      "git"
      "jj"
      "kubectl"
      "rust"
      "talosctl"
    ];

    casks = [
      "antigravity-cli"
      "claude"
      "discord"
      "google-gemini"
      "linear"
      "obsidian"
      "rectangle"
      "signal"
      "whatsapp"
      "zed"
    ];

    masApps = { };
  };
}

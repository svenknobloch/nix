{
  # Enable Touch ID for sudo (including inside tmux/screen sessions).
  security.pam.services.sudo_local = {
    touchIdAuth = true;
    reattach = true;
  };
}

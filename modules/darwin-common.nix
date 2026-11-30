{ pkgs, ... }:
{
  # Common Darwin configuration shared between all macOS hosts

  # TouchID for sudo
  security.pam.services.sudo_local.touchIdAuth = true;

  # GPG agent configuration
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  # enableSSHSupport only exports SSH_AUTH_SOCK from shell init, so apps
  # launched from the Dock/Raycast/Finder still see macOS's own ssh-agent.
  # Point launchd's user environment at gpg-agent so GUI apps inherit it.
  launchd.user.agents.gpg-agent-ssh-sock.serviceConfig = {
    ProgramArguments = [
      "/bin/sh"
      "-c"
      "/bin/launchctl setenv SSH_AUTH_SOCK \"$(${pkgs.gnupg}/bin/gpgconf --list-dirs agent-ssh-socket)\""
    ];
    RunAtLoad = true;
  };
}

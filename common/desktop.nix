{ ... }:
{
  environment.pathsToLink =
    [ "/libexec" ]; # links /libexec from derivations to /run/current-system/sw

  services.libinput = {
    enable = true;
    touchpad.scrollMethod = "edge";
  };

  services.displayManager.defaultSession = "xsession";

  # The keyring holds the GPG passphrase for sops (see home.nix); lightdm's PAM stack
  # unlocks it with the login password so the i3 session never asks for it.
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.lightdm.enableGnomeKeyring = true;

  services.xserver = {
    videoDrivers = [ "modesetting" ];
    enable = true;
    displayManager = {
      lightdm.enable = true;
      startx.enable = true;
      session = [{
        manage = "desktop";
        name = "xsession";
        start = "exec $HOME/.xsession";
      }];
    };
    desktopManager = { xterm.enable = false; };
    xrandrHeads = [
      {
        output = "HDMI-1";
        primary = true;
      }
      {
        output = "HDMI-2";
        primary = false;
      }
    ];
    xkb.layout = "es";
    xkb.options = "eurosign:e";
  };

  services.printing.enable = true;
}

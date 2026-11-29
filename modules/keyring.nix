{ pkgs, ... }: {
  services.gnome.gnome-keyring.enable = true;

  # use your display manager's PAM service: gdm, sddm, lightdm, greetd, or login for TTY
  security.pam.services.sddm.enableGnomeKeyring = true;

  environment.systemPackages = with pkgs; [ libsecret ];  # libsecret provides secret-tool
}

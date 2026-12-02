# KeePassXC: start minimized on login and auto-unlock with the password
# stored in the Secret Service (KWallet / GNOME Keyring).
# run 'secret-tool store --label="KeePassXC main" keepassxc main' to store password on new install
{ pkgs, ... }:

let
  keepassxc = pkgs.keepassxc;
  database = "$HOME/.syncthing/KeepassDB/Passwords.kdbx";

  launcher = pkgs.writeShellScript "keepassxc-autounlock" ''
    db="${database}"

    # Get the password from the Secret Service. If that fails (keyring
    # locked, entry missing), open KeePassXC normally so you can type it.
    if pw="$(${pkgs.libsecret}/bin/secret-tool lookup keepassxc main)" && [ -n "$pw" ]; then
      printf '%s\n' "$pw" | ${keepassxc}/bin/keepassxc --minimized --pw-stdin "$db"
    else
      exec ${keepassxc}/bin/keepassxc "$db"
    fi
  '';
in
{
  systemd.user.services.keepassxc = {
    description = "KeePassXC (auto-unlocked from Secret Service)";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];

    serviceConfig = {
      ExecStart = "${launcher}";
      # Restart only if it crashes; quitting KeePassXC normally keeps it closed.
      Restart = "on-failure";
      RestartSec = 3;
    };
  };
}

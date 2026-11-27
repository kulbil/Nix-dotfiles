{ pkgs, ... }:
{
    services.mullvad-vpn = {
        enable = true;
        package = pkgs.mullvad-vpn;  # the default, pkgs.mullvad, is CLI-only; this one includes the GUI
    };
}

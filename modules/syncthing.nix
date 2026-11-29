{ ... }:
{
    services.syncthing = {
    enable = true;
    user = "martin";                       # run as your user, not the default "syncthing" user
    dataDir = "/home/martin";              # default folder location
    configDir = "/home/martin/.config/syncthing";
    openDefaultPorts = true;                 # opens 22000 TCP/UDP and 21027 UDP for sync and discovery
    };
}

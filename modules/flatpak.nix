{ ... }:
{
  services.flatpak.enable = true;
  services.flatpak.remotes = [
    { name = "flathub"; location = "https://dl.flathub.org/repo/flathub.flatpakrepo"; }
  ];
  services.flatpak.packages = [
    { appId = "com.discordapp.Discord"; origin = "flathub"; }  # Discord
    { appId = "org.vinegarhq.Sober"; origin = "flathub"; }  # Sober
    { appId = "com.dec05eba.gpu_screen_recorder"; origin = "flathub"; }  # GPU recorder
    { appId = "com.modrinth.ModrinthApp"; origin = "flathub"; }  # Modrinth
    { appId = "app.fluxer.Fluxer"; origin = "flathub"; }  # Fluxer
    {
      flatpakref = "https://flatpak.ladybird.org/ladybird.flatpakref";
      sha256 = "11yvglmzxaxzhlkiy2qvybvas2djl8rzzcad1j86dksb528csr3q";  # replace, see below
    }  # Ladybird
  ];
  xdg.portal.enable = true; # Needed for Flatpak app integration (file pickers, theming, etc.)
}

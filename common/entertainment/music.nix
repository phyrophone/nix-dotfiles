{pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    spotify

    musescore
    muse-sounds-manager
    audacity
  ];
}

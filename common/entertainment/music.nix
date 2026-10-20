{pkgs, lib, config, ... }: {
  environment.systemPackages = with pkgs; [
    spotify

    # TODO: re-add when build failure is fixed
    # musescore
    # muse-sounds-manager
    # audacity
  ];
}

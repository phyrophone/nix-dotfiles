{
  boot.tmp.cleanOnBoot = true;

  preservation = {
    enable = true;

    preserveAt."/persistent" = {
      directories = [
        "/var/lib/systemd/timers"
        "/var/lib/nixos"
        "/var/log"
        "/etc/nixos"
        "/tmp"
        {
          directory = "/var/lib/nixos";
          inInitrd = true;
        }
      ];

      files = [
        {
          file = "/etc/machine-id";
          inInitrd = true;
        }
      ];

      # Preserve user files
      users.zephyr = {
        directories = [
          "Documents"
          "Pictures"
          "Music"

          ".paradoxlauncher"
          "Muse Sounds"

          ".config/mozilla"
          ".config/spotify"
          ".config/vesktop"
          ".config/noctalia"

          ".local/share/Steam"
          ".local/share/keyrings"
          ".local/share/direnv"
          ".local/share/Paradox Interactive"
          ".local/share/muse-sounds-manager"
          ".local/share/MuseSampler"
          ".local/share/akregator"

          ".local/state/noctalia"
          ".local/state/vicinae"

          ".cache/spotify"
        ];
        files = [
          {
            file = ".config/kclockrc";
            how = "symlink";
            createLinkTarget = true;
          }
          {
            file = ".config/kclockdrc";
            how = "symlink";
            createLinkTarget = true;
          }
          # ".config/kclockrc"
          ".local/share/fish/fish_history"
        ];
      };
    };
  };

  systemd.tmpfiles.settings = {
    "preservation"."/tmp".d = {
      group = "root";
      mode = "1777";
      user = "root";
    };
  };
  # systemd-machine-id-commit.service would fail, but it is not relevant
  # in this specific setup for a persistent machine-id so we disable it
  #
  # see the firstboot example below for an alternative approach
  systemd.suppressedSystemUnits = [ "systemd-machine-id-commit.service" ];
}

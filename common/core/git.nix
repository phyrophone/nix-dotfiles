{ pkgs, ... }: {
  programs.git = {
    enable = true;
    config = [
      {
        core.excludesFile = "/home/zephyr/Documents/nixos/common/git/global-gitignore";
        init.defaultBranch = "main";
        user = {
          email = "255566614+phyrophone@users.noreply.github.com";
          name = "phyrophone";
        };
        "includeIf \"gitdir:/home/zephyr/Documents/nixos/\"" = {
          path = "/home/zephyr/Documents/nixos/.gitconfig";
        };
      }
    ];
  };
  environment.systemPackages = with pkgs; [ gh ];
}

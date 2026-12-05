{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [ kdePackages.akregator ];
}

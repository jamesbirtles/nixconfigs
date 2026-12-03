{
  config,
  lib,
  pkgs,
  ...
}:
{
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    trusted-users = [
      "root"
      "@wheel"
    ];
    accept-flake-config = true;
    extra-substituters = [
      "https://noctalia.cachix.org"
      "https://jameshbirtles.cachix.org"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "jameshbirtles.cachix.org-1:bnBHVErVetzMeKpQxGNzLyNzL7nN2YbS4ZmRw/0AHMg="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };

  nixpkgs.config.allowUnfree = true;

  programs.nix-ld.enable = true;
  services.envfs.enable = true;

  programs.nh = {
    enable = true;
    flake = "/home/james/nixconfigs";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep-since 30d --keep 10";
    };
  };

  boot.kernelPackages = pkgs.linuxPackages_7_3;
  boot.loader.systemd-boot.configurationLimit = 10;

  security.pam.loginLimits = [
    {
      domain = "*";
      type = "-";
      item = "nofile";
      value = "524288";
    }
  ];

  systemd.settings.Manager.DefaultLimitNOFILE = "524288";
  systemd.user.settings.Manager.DefaultLimitNOFILE = "524288";
}

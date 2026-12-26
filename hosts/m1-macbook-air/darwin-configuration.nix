{ pkgs, ... }: {
  system.primaryUser = "atsune";
  nix.enable = false;

  # settings for nixpkgs
  nixpkgs.config.allowUnfree = true; # allow third party software
  # system packages obtained from nixpkgs
  environment.systemPackages = with pkgs; [
    cargo
    curl
    git
    gh
    luajit
    neovim
    nodejs_22
    python311
    ruby
    rustc
    tmux
    vim
    wget
  ];

  # settings for homebrew
  homebrew = {
    enable = true;
    onActivation.cleanup = "zap";
    onActivation.autoUpdate = true;
    onActivation.upgrade = true;
    taps = [
      "dominion525/tap"
    ];
    casks = [
      "adobe-acrobat-reader"
      "antigravity"
      "bambu-studio"
      "copilot-cli"
      "dominion525/tap/cmd-eikana"
      "discord"
      "firefox"
      "gimp"
      "google-chrome"
      "google-drive"
      "microsoft-office"
      "microsoft-teams"
      "obs"
      "obsidian"
      "openscad@snapshot"
      "orcaslicer"
      "slack"
      "visual-studio-code"
      "zoom"
    ];
  };

  # system settings for macOS
  system.defaults.NSGlobalDomain.AppleShowAllExtensions = true;
  system.stateVersion = 5;
  security.pam.services.sudo_local.touchIdAuth = true;
}

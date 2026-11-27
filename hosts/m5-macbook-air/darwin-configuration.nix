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
    luajit
    neovim
    nodejs_22
    ollama
    python311
    ruby
    rustc
    tmux
    uv
    vim
    wget
  ];

  # settings for homebrew
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      # CRITICAL: Changing this to "zap" or "uninstall" natively forces
      # nix-darwin to supply the safety flags (--force) Homebrew demands.
      #cleanup = "zap";
      cleanup = "none";
    };
    taps = [
      "tangency-labs/tap"
      "VOICEVOX/voicevox"
    ];

    casks = [
      "adobe-acrobat-reader"
      "antigravity"
      "anythingllm"
      "bambu-studio"
      "brave-browser"
      "cmux"
      "copilot-cli"
      "discord"
      "docker-desktop"
      "firefox"
      "gimp"
      "google-chrome"
      "google-drive"
      "google-japanese-ime"
      "lm-studio"
      "microsoft-office"
      "microsoft-teams"
      "obs"
      "obsidian"
      "openscad@snapshot"
      "orcaslicer"
      "raspberry-pi-imager"
      "slack"
      "tangency-labs/tap/solidcraft"
      "visual-studio-code"
      "zoom"
      {
        name = "voicevox";
        args = { no_quarantine = true; };
      }
    ];
  };

  # system settings for macOS
  system.defaults.NSGlobalDomain.AppleShowAllExtensions = true;
  system.stateVersion = 5;
  security.pam.services.sudo_local.touchIdAuth = true;
}

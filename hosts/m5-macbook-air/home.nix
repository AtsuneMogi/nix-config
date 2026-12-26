{ pkgs, ... }:
{
  imports = [
    ../../modules/dotfiles.nix
  ];

  home.username = "atsune";
  home.homeDirectory = "/Users/atsune"; # for macOS

  home.packages = with pkgs; [
    # --- dev tools ---
    #platformio
    (texlive.combine {
    inherit (texlive)
      scheme-medium
      collection-langjapanese
      collection-fontsrecommended
      latexmk
      # --- latex packages ---
      hypernat
      lastpage;
    })

    # --- CLI tools ---
    fastfetch
    htop
    openssh
    starship
    wireshark-cli
    yazi
  ];

  programs.home-manager.enable = true;
  home.stateVersion = "25.11";
}

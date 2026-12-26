{ pkgs, ... }:
let
  cmdEikanaPkg = import ../../modules/cmd-eikana.nix { inherit pkgs; };
  platformioPkg = import ../../modules/platformio.nix { inherit pkgs; };
in {
  imports = [
    ../../modules/dotfiles.nix
  ];

  home.username = "atsune";
  home.homeDirectory = "/Users/atsune"; # for macOS

  home.packages = with pkgs; [
    # --- dev tools ---
    platformioPkg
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
    ranger
    starship
    wireshark-cli
    cmdEikanaPkg
  ];

  programs.home-manager.enable = true;
  home.stateVersion = "25.11";
}

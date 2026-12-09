{ inputs, pkgs, ... }:

{
  imports = [
    ./settings/rex/areksou.nix
    ./settings/ssh/areksou.nix
    ./settings/zsh/areksou.nix
  ];

  home.username = "alexandre";
  home.homeDirectory = "/Users/alexandre";
  home.stateVersion = "26.11";
  home.packages = with pkgs; [
    # Applications
    tmux

    # Basic Dependencies
    fd
    fzf
    git
    ripgrep
    tree-sitter

    # Common Utilities
    dos2unix
    ipcalc
    jq
    starship
    tree
    yq

    # Extensions & Plug-ins
    shellcheck
    shfmt
    zsh-autosuggestions
    zsh-vi-mode
  ];

  home.file = {
    ".hushlogin" = { text = ""; };
    "Library/Application Support/RetroArch/config" = {
      recursive = true;
      source = ./settings/retroarch;
    };
  };

  manual = {
    manpages.enable = false;
    html.enable = false;
    json.enable = false;
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;

    config = {
      global = {
        warn_timeout = "30s";
      };
    };
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  xdg.configFile = {
    "aerospace" = {
      recursive = true;
      source = ./settings/aerospace;
    };
    "nvim" = {
      recursive = true;
      source = ./settings/nvim;
    };
    "starship.toml".source = ./settings/starship/starship.toml;
  };
}

{ config, inputs, pkgs, ... }:

{
  imports = [
    ./settings/ssh/mordor.nix
    ./settings/zsh/mordor.nix
  ];

  home.username = "mordor";
  home.homeDirectory = "/Users/mordor";
  home.stateVersion = "26.11";
  home.packages = with pkgs; [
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

    # Containers & Virtualization
    lima-full
    colima
    docker-buildx
    docker-client
    docker-credential-helpers

    # Extensions & Plug-ins
    zsh-autosuggestions
    zsh-vi-mode

    # External Services
    actionlint
    gh
    google-cloud-sdk
    tenv
  ];

  home.file = {
    ".hushlogin" = { text = ""; };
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
    "nvim" = {
      recursive = true;
      source = ./settings/nvim;
    };
    "starship.toml".source = ./settings/starship/starship.toml;
  };
}

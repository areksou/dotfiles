{ inputs, pkgs, ... }:

{
  imports = [
    ./settings/llm/gondor.nix
    ./settings/rex/gondor.nix
    ./settings/ssh/gondor.nix
    ./settings/zsh/gondor.nix
  ];

  home.username = "gondor";
  home.homeDirectory = "/Users/gondor";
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
    shellcheck
    starship
    tree
    yq

    # Containers & Virtualization
    lima-full
    colima
    docker-buildx
    docker-client
    docker-compose
    docker-credential-helpers

    # Extensions & Plug-ins
    zsh-autosuggestions
    zsh-vi-mode

    # Formatting & Coding
    shfmt

    # Reliability Engineering
    postgresql
    socat
    sysbench
    watch
  ];

  home.file = {
    ".docker/config.json".text = builtins.toJSON {
      cliPluginsExtraDirs = [
        "${pkgs.docker-compose}/libexec/docker/cli-plugins"
        "${pkgs.docker-buildx}/libexec/docker/cli-plugins"
      ];
    };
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

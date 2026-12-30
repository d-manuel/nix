{ config, pkgs, ... }:
{

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Enable flatpak support
  services.flatpak.enable = true;

  # Install docker
  virtualisation.docker.enable = true;

  programs.java.enable = true;
  programs.fuse.enable = true;

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/home/manuel/nix/"; # sets NH_OS_FLAKE variable for you
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.manuel.packages =
    (with pkgs; [
      bat
      brave # removed from repos. use flatpak now
      # cryptomator under cinnamon only flatpak works
      celluloid
      clang-tools
      fzf
      gcc
      gdu
			ghostty
      gparted
			handy
      keepassxc
      lazygit
      localsend
      neovim
      nextcloud-client
      obsidian
      pavucontrol
      pcloud
			proton-vpn
      ranger
      ripgrep
      teamspeak6-client
      # ts-new
      tldr
      trash-cli
      tor-browser
			tor
      unzip
      vscode
      xclip
      xdg-desktop-portal
      xdg-desktop-portal-gtk
			xdotool
      yazi
      yt-dlp
      zellij
      zoxide
    ])
    ++ (with pkgs; [
      # Development
      gh # Github CLI
      opencode
      codex
      tmux
			tree-sitter
			lua-language-server
    ]);

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    git
    vim
    htop
    wget
    nixfmt
    python3
    #python3Packages.pip
  ];

}

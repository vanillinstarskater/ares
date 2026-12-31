{
  config,
  pkgs,
  ...
}: {
  imports = [
    /etc/nixos/hardware-configuration.nix
  ];

  nixpkgs.config.allowUnfree = true;
  programs = {
    firefox.enable = true;
    fish.enable = true;
    mango.enable = true;
    neovim.enable = true;
    nix-ld.enable = true;
    noctalia.enable = true;
    obs-studio = {
      enable = true;
      package = (
        pkgs.obs-studio.override {
          cudaSupport = true;
        }
      );
      plugins = with pkgs.obs-studio-plugins; [
        obs-backgroundremoval
        obs-gstreamer
        obs-pipewire-audio-capture
        obs-vaapi
        obs-vkcapture
        wlrobs
      ];
    };
    steam.enable = true;
    virt-manager.enable = true;
  };
  environment.systemPackages = with pkgs; [
    alacritty
    ardour
    audacity
    clang
    discord
    e2fsprogs
    feh
    git
    gnumake
    go
    gtk4
    keepassxc
    krita
    nodejs
    openssh
    pavucontrol
    polychromatic
    prismlauncher
    ripgrep
    rustup
    stow
    tree-sitter
    unar
    unzip
    uv
  ];
  virtualisation.libvirtd.enable = true;

  security.rtkit.enable = true;
  services = {
    printing.enable = true;
    blueman.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
    };
    xserver.videoDrivers = ["nvidia"];
  };

  users.users."starskater" = {
    isNormalUser = true;
    extraGroups = ["wheel" "networkmanager" "openrazer" "libvirtd"];
    shell = pkgs.fish;
  };

  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      nerd-fonts.hack
    ];
  };

  boot.loader = {
    limine.enable = true;
    efi.canTouchEfiVariables = true;
  };

  networking = {
    hostName = "ares";
    networkmanager.enable = true;
  };

  nix = {
    settings = {
      auto-optimise-store = true;
      experimental-features = ["nix-command" "flakes"];
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
  };

  time.timeZone = "America/Los_Angeles";
  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };
  };

  hardware = {
    graphics.enable = true;
    openrazer.enable = true;
    bluetooth.enable = true;
    nvidia = {
      open = true;
      modesetting.enable = true;
    };
  };

  system.stateVersion = "26.11";
}

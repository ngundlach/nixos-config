{pkgs, ...}: let
  withLibGL = pkg:
    pkgs.symlinkJoin {
      name = pkg.pname;
      paths = [pkg];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram "$out/bin/${pkg.pname}" \
          --prefix LD_LIBRARY_PATH : "${pkgs.lib.makeLibraryPath [pkgs.libGL]}"
      '';
    };

  cli = with pkgs; [
    cheese
    guvcview
    lego
    hydra-check
    wtype
    tree
    trash-cli
    tokei
    imagemagick
    zenith
    fzf
    carapace
    ncdu
    bat
    moor
    tealdeer
    iotop
    prettyping
    powertop
    yt-dlp
    termdown
    brightnessctl
    playerctl
    bluetui
    atuin
    wget
    curl
    fastfetch
    stow
    curlie
    killall
    ripgrep
    fd
    jq
    jqp
    jql
    dust
    dig
    nmap
    htop
    newsboat
    lazydocker
    translate-shell
    poppler-utils
  ];

  dev = with pkgs; [
    geckodriver
    ansible
    kubectl
    kubernetes-helm
    jdk25
    flutter
    dotnet-sdk_10
    (python3.withPackages (ps: [
      ps.dbus-python
    ]))
    go
    golangci-lint
    odin
    clang
    clang-tools
    gnumake
    llvm
    git
    gh
    gh-dash
    tuicr
    bun
    vscode-fhs
    podman-compose
    podman-desktop
    (withLibGL jetbrains.rust-rover)
    (withLibGL jetbrains.rider)
    (withLibGL jetbrains.idea)
    (withLibGL jetbrains.clion)
    (withLibGL jetbrains.datagrip)
    (withLibGL android-studio)
    texliveBasic
    luaPackages.tree-sitter-cli
  ];

  ai = with pkgs; [
    pi-coding-agent
    opencode
    herdr
    mcp-nixos
    openspec
  ];

  gui = with pkgs; [
    bitwarden-desktop
    teams-for-linux
    eloquent
    drawy
    gimp-with-plugins
    mpv
    fuzzel
    libreoffice
    hunspell
    hunspellDicts.de_DE
    hunspellDicts.en_US-large
    hunspellDicts.en_GB-large
    heroic
    chromium
    signal-desktop
    qalculate-gtk
    kdePackages.dolphin
    spotify
    nemo-with-extensions
    nemo-seahorse
    nemo-fileroller
    nemo-preview
    nemo-emblems
    discord
    element-desktop
    brave
    seahorse
    keepassxc
    zathura
    zathuraPkgs.zathura_core
    zathuraPkgs.zathura_pdf_poppler
    imv
    bruno
    pavucontrol
    quickshell
  ];

  games = with pkgs; [
    kdePackages.kpat
    kdePackages.kmahjongg
  ];
in {
  nixpkgs.config.permittedInsecurePackages = [
    "rider-2026.2.4"
    "clion-2026.2.4.1"
  ];

  environment.systemPackages = with pkgs;
    [
      dnsmasq
      e2fsprogs
      libsecret
      libva
      intel-gpu-tools
      mesa-demos
      xwayland-satellite
      libnotify
      hyprpaper
      bibata-cursors
      swaylock
      ntfs3g
      p7zip
      gvfs
      folder-color-switcher
      nushell
      ffmpeg-full
      slurp
      grim
      wev
      wl-clipboard
    ]
    ++ cli
    ++ dev
    ++ ai
    ++ gui
    ++ games;

  xdg.portal = {
    enable = true;
    config.common = {
      default = "hyprland";
    };
    extraPortals = [
      pkgs.xdg-desktop-portal-hyprland
      pkgs.xdg-desktop-portal-gtk
    ];
  };

  programs = {
    nm-applet.enable = true;
    hex.enable = true;
    virt-manager.enable = true;
    steam.enable = true;
    hyprland.enable = true;
    niri.enable = true;
    zsh.enable = true;
    foot.enable = true;
    nh = {
      enable = true;
      flake = "/home/nils/nixos";
    };
    thunderbird.enable = true;
    firefox.enable = true;
    lazygit.enable = true;
    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
    localsend = {
      enable = true;
      openFirewall = true;
    };

    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        libX11
        libXcomposite
        libXdamage
        libXext
        libXfixes
        libXi
        libXtst
        libxcb
        libXrender
        libxkbfile
        libpulseaudio
        libbsd
        wayland
        libpng
        nss
        nspr
        expat
        mesa
        glib
        glibc
        zlib
        libdrm
      ];
    };
  };

  fonts.packages = with pkgs; [
    nerd-fonts.geist-mono
    nerd-fonts.jetbrains-mono
    nerd-fonts.meslo-lg
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    roboto
    roboto-flex
    roboto-slab
    roboto-serif
    roboto-mono
  ];

  virtualisation = {
    podman = {
      enable = true;
      dockerCompat = true;
    };
    libvirtd = {
      enable = true;
      qemu.swtpm.enable = true;
    };
  };
}

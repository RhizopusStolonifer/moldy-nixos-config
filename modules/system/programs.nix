{ pkgs, inputs, ... }:
{
  programs = {
    zsh.enable = true;
    gpu-screen-recorder.enable = true;
  };
  services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;
  };
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc
      glib
      gdk-pixbuf
      gtk3
      pango
      cairo
      atk
      at-spi2-atk
      at-spi2-core
      nss
      nspr
      cups
      dbus
      expat
      libdrm
      libgbm
      mesa
      libGL
      libxkbcommon
      alsa-lib
      systemd
      libnotify
      libsecret
      libuuid
      fontconfig
      freetype
      libX11
      libXcomposite
      libXdamage
      libXext
      libXfixes
      libXrandr
      libxcb
      libxshmfence
      libXcursor
      libXi
      libXinerama
      libXrender
      libXtst
      libXScrnSaver
      zlib
      freetype
      icu
      libICE
      libSM
      dconf
      nss
      nspr
      alsa-lib
      libuv
      libuvc
      harfbuzz
      vulkan-loader
      gmp
      libuv
      libuvc
    ];
  };

  environment.systemPackages = with pkgs; [
    smartmontools
    #fluxer-canary  # doesn't work for some reason
    transmission_4-gtk
    icu
    openssl
    jdk
    maven
    wine-wayland
    python314Packages.beautifulsoup4 # for dms anime schedule widget
    brave
    #qutebrowser    # still accepts eMudhra certs
    ungoogled-chromium
    fzf
    fd
    librewolf
    protonup-qt
    proton-vpn-cli
    ani-cli
    gnused
    curl
    yt-dlp
    songrec
    python314Packages.libpulse
    fastfetch
    hyfetch
    pokeget-rs
    dracula-icon-theme
    p7zip
    picard
    songrec
    puddletag
    umu-launcher
    nix-search
    supersonic
    libqalculate
    unrar
    dialog
    libnotify
    freerdp
    termsonic
    karere
    nchat
    whatsie
    usbutils
    heroic
    linecast
    scrcpy
    bottom
    btop
    zoom-us
    r2modman
    proton-pass
    moonlight
    rstudio
    eden
    ruffle
    fahclient
    libuv
    libuvc
    uv
    beets
    py7zr # dependency for something
    strawberry
    calibre
    protontricks
    rsync

    (python3.withPackages (
      python-pkgs: with python-pkgs; [
        numpy
        scipy
        sympy
        matplotlib
        adb-shell
        pyarrow
        requests
      ]
    ))

    (rWrapper.override {
      packages = with rPackages; [
        tidyverse
        languageserver
        dbplyr
        shiny
        DT
        RSQLite
        shinyalert
        shinydashboard
        shinythemes
        DBI
        shinyjs
      ];
    })
    (rstudioWrapper.override {
      packages = with rPackages; [
        tidyverse
        languageserver
        dbplyr
        shiny
        DT
        RSQLite
        shinyalert
        shinydashboard
        shinythemes
        DBI
        shinyjs
      ];
    })
  ];

  nixpkgs.overlays = [
    inputs.fluxer.overlays.default
    (final: prev: {
      fluxer-canary = prev.fluxer-canary.overrideAttrs (old: {
        installPhase =
          builtins.replaceStrings [ "opt/Fluxer Canary" ] [ "opt/fluxer-canary" ]
            old.installPhase;
      });
    })
  ];

  nix.settings = {
  };
}

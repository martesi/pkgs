{ config, lib, modulesPath, pkgs, ... }:

let
  version = lib.removeSuffix "\n" (builtins.readFile ./version);
  flclash = pkgs.runCommand "flclash-0.9.5" {
    src = pkgs.fetchurl {
      url = "https://github.com/chen08209/FlClash/releases/download/v0.9.5/FlClash-0.9.5-linux-amd64.AppImage";
      sha256 = "aea1c4b7646b3149512369347e80abd1a7f05e1a7340d13750a4984125a789ef";
    };
    meta = {
      description = "Graphical proxy client based on Clash";
      homepage = "https://github.com/chen08209/FlClash";
      license = lib.licenses.gpl3Only;
      platforms = [ "x86_64-linux" ];
      mainProgram = "flclash";
    };
  } ''
    install -Dm755 "$src" "$out/bin/flclash"
    mkdir -p "$out/share/applications"
    cat > "$out/share/applications/flclash.desktop" <<'EOF'
    [Desktop Entry]
    Type=Application
    Name=FlClash
    Exec=flclash
    Icon=network-workgroup
    Terminal=false
    Categories=Network;
    EOF
  '';
  winc = let
    pname = "winc";
    version = "0.3.1030";
    src = pkgs.fetchurl {
      url = "https://github.com/DEEIX-AI/Winc/releases/download/v${version}/Winc-${version}-linux-x64.AppImage";
      sha256 = "86aa46def0a4ec8c36ff4d3d8373cfdd22fea61ac9e1253ec86d2ec4ab9bd4e4";
    };
    appimageContents = pkgs.appimageTools.extract { inherit pname version src; };
  in pkgs.appimageTools.wrapType2 {
    inherit pname version src;
    extraInstallCommands = ''
      install -Dm644 ${appimageContents}/winc.desktop "$out/share/applications/winc.desktop"
      install -Dm644 ${appimageContents}/winc.png "$out/share/icons/hicolor/256x256/apps/winc.png"
    '';
    meta = {
      description = "Native code editor";
      homepage = "https://winc.si/";
      license = lib.licenses.gpl3Plus;
      platforms = [ "x86_64-linux" ];
      mainProgram = "winc";
    };
  };
in
{
  imports = [
    (modulesPath + "/installer/cd-dvd/installation-cd-graphical-combined.nix")
  ];

  system.nixos = {
    distroName = "NixOS Workspace";
    label = version;
  };

  image.baseName = lib.mkForce "nixos-workspace-${version}-${pkgs.stdenv.hostPlatform.system}";
  isoImage.volumeID = "NIXOS_WS_2611_1";

  # The official installation base enables broad device detection and
  # redistributable firmware. Keep these settings explicit at this layer.
  hardware.enableAllHardware = true;
  hardware.enableRedistributableFirmware = true;
  hardware.bluetooth.enable = true;

  services.blueman.enable = true;
  services.fwupd.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  virtualisation.podman.enable = true;

  programs.appimage = {
    enable = true;
    binfmt = true;
  };
  programs.nix-ld.enable = true;

  programs.localsend.enable = true;

  i18n.inputMethod = {
    enable = true;
    type = "ibus";
    ibus = {
      engines = [ pkgs.ibus-engines.libpinyin ];
      waylandFrontend = true;
    };
  };

  programs.dconf.profiles.user.databases = [
    {
      settings = {
        "com/github/libpinyin/ibus-libpinyin/libpinyin" = {
          double-pinyin = true;
          # ibus-libpinyin 1.16.6: ZGPY is index 3 in liststoreDoublePinyin.
          double-pinyin-schema = lib.gvariant.mkInt32 3;
        };
        "org/gnome/desktop/input-sources".sources = [
          (lib.gvariant.mkTuple [ "xkb" "us" ])
          (lib.gvariant.mkTuple [ "ibus" "libpinyin" ])
        ];
        "org/freedesktop/ibus/general".preload-engines = [
          "xkb:us::eng"
          "libpinyin"
        ];
      };
    }
  ];

  # Plasma launches IBus through KWin rather than XDG autostart.
  environment.etc."xdg/kwinrc".text = ''
    [Wayland]
    InputMethod=${config.i18n.inputMethod.package}/share/applications/org.freedesktop.IBus.Panel.Wayland.Gtk3.desktop
  '';

  services.pcscd.enable = true;
  services.udev.packages = [ pkgs.yubikey-personalization ];

  # The official graphical image already provides Firefox, GParted,
  # GNOME/Plasma, and the LTS/latest-kernel boot choices.
  environment.systemPackages = with pkgs; [
    aria2
    bat
    btop
    direnv
    dnsutils
    dmidecode
    eza
    fd
    fastfetch
    file
    flclash
    fzf
    gh
    git-lfs
    gnome-disk-utility
    helix
    iperf3
    jq
    keepassxc
    lshw
    lm_sensors
    lsof
    mihomo
    mtr
    mpv
    neovim
    nix-output-monitor
    nix-tree
    nixd
    nmap
    opencode
    rclone
    ripgrep
    rsync
    smartmontools
    strace
    tcpdump
    tree
    usbutils
    pciutils
    nvme-cli
    yq-go
    yubikey-manager
    winc
    zellij
    zoxide
  ];
}

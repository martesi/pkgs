{ lib, modulesPath, pkgs, ... }:

let
  version = lib.removeSuffix "\n" (builtins.readFile ./version);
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
    fzf
    gh
    git-lfs
    gnome-disk-utility
    helix
    iperf3
    jq
    lshw
    lm_sensors
    lsof
    mtr
    mpv
    neovim
    nix-output-monitor
    nix-tree
    nixd
    nmap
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
    zellij
    zoxide
  ];
}

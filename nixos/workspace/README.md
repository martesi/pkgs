# NixOS Workspace

A graphical live image built as a superset of the official NixOS 26.11
combined installer image. Use it to install or repair systems, diagnose
hardware, or work from a temporary Linux desktop.

## What it includes

- Official GNOME and Plasma desktop boot choices.
- Official LTS and latest-kernel boot choices.
- The upstream installation base with broad hardware detection,
  common storage and network drivers, and redistributable firmware.
- Bluetooth and audio support.
- Firmware update support through fwupd.
- Podman for temporary containers.
- LocalSend for file transfers on the local network. Start it from the app menu.
- IBus with Ziguang Double Pinyin (紫光双拼) and Noto Sans CJK fonts.
- KeePassXC and YubiKey Manager CLI (`ykman`), with PC/SC and USB rules.
- Native AppImage execution through `appimage-run` and `binfmt`, and
  `nix-ld` for dynamically linked Linux binaries.
- A browser, editors (including Winc), Nix development tools, OpenCode,
  network diagnostics, hardware diagnostics, and storage tools.
- Mihomo and [FlClash](https://github.com/chen08209/FlClash/tree/v0.9.5)
  (a checksum-pinned upstream AppImage). Proxy tools are
  installed but not configured or started by default.

The image does not include host-specific settings, SSH keys, or credentials.
The live environment is disposable. Store work on an external or network
volume before shutdown.

## Chinese input

The live desktop starts with its English keyboard layout. Intelligent Pinyin
is preconfigured to use Ziguang Double Pinyin (紫光双拼).

- GNOME: switch to **Chinese (Intelligent Pinyin)** with **Super+Space**.
- Plasma on Wayland: switch input methods with **Super+Space** or use the
  IBus tray icon and select **Intelligent Pinyin**.

## Build

From this directory:

```sh
nix build .#iso
```

The ISO is available under `result/iso/`.

The flake targets `x86_64-linux`. Its `flake.lock` pins the Nixpkgs
`nixos-26.11` channel.

## Versioning and releases

The `version` file controls the image release version. The first release is
`26.11.1`: the first image release based on NixOS 26.11. This is the image
version, not an upstream NixOS patch release.

For an image release:

1. Update `version`.
2. Update `flake.lock` when the NixOS channel changes.
3. Push a matching tag, for example `v26.11.1`.

The GitHub Actions workflow builds the ISO and publishes the image, SHA-256
checksum, and build metadata as a GitHub Release. Pull requests and manual
workflow runs also build the ISO and upload it as an artifact.

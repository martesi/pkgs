# pkgs

Build and distribute custom container images, live system images, and portable Windows tools.

## Outputs

- `caddy/Dockerfile` — official Caddy Alpine image with Cloudflare DNS and OIDC plugins.
- `caddy/manifest.json` — Caddy image metadata; `version` is the next numeric GHCR tag to publish.
- `agentdock/Dockerfile` — official AgentDock runtime with Nix copied from the official Nix image.
- `agentdock/manifest.json` — AgentDock image metadata; `version` is the next numeric GHCR tag to publish.
- `nixos/workspace/` — graphical NixOS 26.11 live image with broad hardware support and a temporary-workspace toolkit.

## Development

Build the OCI images:

```sh
docker build -t custom/caddy caddy
docker build -t custom/agentdock agentdock
```

Build the NixOS live image:

```sh
cd nixos/workspace
nix build .#iso
```

Each image has its own CI workflow. Caddy and AgentDock use numeric GHCR tags and advance their manifests after a successful publish. The NixOS image uses explicit image versions and GitHub Releases.

## NixOS workspace image

The image extends the official NixOS 26.11 graphical combined installer. It keeps the upstream GNOME and Plasma boot choices and the LTS/latest-kernel choices. It adds broad hardware detection, redistributable firmware, Bluetooth, audio, firmware updates, Podman, and a practical development and diagnostics toolkit.

Pull requests and manual workflow runs build the ISO and upload an artifact. A matching version tag, such as `v26.11.1`, publishes the ISO, SHA-256 checksum, and build metadata as a GitHub Release. See [the image README](nixos/workspace/README.md) for details.

## Dependency updates

Enable the Renovate GitHub app for this repository and select Interactive mode
in the Mend Developer Portal; Silent mode only looks up updates. `renovate.json`
enables a Dependency Dashboard. Renovate merges PRs after their checks
pass; failed update PRs are assigned to `martesi`. Merging a Dockerfile or image
workflow update to `main` triggers the corresponding image build and publish.

If updates stop, check the Dependency Dashboard and the
[Renovate job logs](https://developer.mend.io/).

## Martesi Scoop bucket

Scoop manifests for portable Windows tools used by the Martesi Helldivers 2
tooling workflow, plus Argus.

## Install

```powershell
scoop bucket add martesi https://github.com/martesi/pkgs
scoop install martesi/argus
scoop install martesi/hd2-mod-quick-deploy
scoop install martesi/hd2-mod-setting-gui
scoop install martesi/hd2-mod-migrator
scoop install martesi/hd2-audio-modder
```

The bucket's scheduled Excavator workflow checks upstream GitHub releases every
four hours and commits manifest updates when versions or asset hashes change.

# maxpkgs

Personal Nix packages, overlay, and small NixOS modules for audio tools I use that are missing from nixpkgs, need newer versions, or need packaging choices that fit my systems.

This repo is Linux-audio heavy. Several packages are proprietary or otherwise unfree, so read the upstream license before using or redistributing anything.

## Packages

Available platforms are `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`.

| Attribute                                                                      | Version                                                                                         | Platforms                    | Provides                                                                            |
| ------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------- | ---------------------------- | ----------------------------------------------------------------------------------- |
| `amplocker`                                                                    | 1.6.2                                                                                          | x86_64-linux, aarch64-darwin | Standalone, AU (macOS), LV2 (Linux), VST3                                           |
| `audiogridder`                                                                 | 1.2.0                                                                                           | All                          | AudioGridder server, AU (macOS), VST3                                               |
| `auburn-sounds`, `auburn-sounds-free`                                          | Selene 1.1; Graillon 3.2; Inner Pitch 2.1; Lens 1.4; Renegate 1.6; Panagement 2.8; Couture 1.10 | x86_64-linux, aarch64-darwin | Free AU/CLAP/VST2/VST3 (macOS) or CLAP/LV2/VST2/VST3 (Linux) suite                  |
| `auburn-sounds-full`                                                           | same as free suite                                                                              | x86_64-linux, aarch64-darwin | Paid suite; see [Paid Packages](#paid-packages)                                     |
| `auburn-sounds-{selene,graillon,inner-pitch,lens,renegate,panagement,couture}` | corresponding suite version                                                                     | x86_64-linux, aarch64-darwin | Individual free editions; each has `.full`/`.paid`                                  |
| `bitwig6`                                                                      | 6.2-beta-3                                                                                      | x86_64-linux, aarch64-darwin | Bitwig Studio                                                                       |
| `chow-tape-model`                                                              | 2.11.4                                                                                          | All                          | Standalone, AU (macOS), CLAP, LV2 (Linux), VST3                                     |
| `drumlocker`                                                                   | 1.0.3                                                                                           | x86_64-linux, aarch64-darwin | AU (macOS), LV2 (Linux), VST3, and sample-data helper                               |
| `gvst`                                                                         | 2024-09-25                                                                                      | x86_64-linux                 | VST2 suite                                                                          |
| `guitar-pro8`                                                                  | 8.1.5-31                                                                                        | x86_64-linux, aarch64-darwin | Native macOS app; Windows installer with Wine helper on Linux                        |
| `ildaeil`                                                                      | unstable-2026-11-13                                                                             | Linux                        | Audio plug-in host                                                                  |
| `inner-pitch`, `inner-pitch-free`, `inner-pitch-full`                          | 2.1                                                                                             | x86_64-linux, aarch64-darwin | Auburn Sounds Inner Pitch aliases                                                   |
| `js-inflator`                                                                  | 2.0.3.2                                                                                         | All                          | VST3                                                                                |
| `libonnxruntime-neuralnote`                                                    | 1ac0228d5d07890c0a504fbdeb6588e00afe1b8a                                                        | All                          | NeuralNote support library                                                          |
| `melissa`                                                                      | 4.5.0                                                                                           | x86_64-linux                 | Standalone practice player with stem separation                                     |
| `minimeters`, `minimeters-demo`                                                | 1.0.30                                                                                          | All                          | Demo standalone, AU (macOS), CLAP, VST3                                             |
| `minimeters-full`                                                              | 1.0.30                                                                                          | All                          | Paid standalone, AU (macOS), CLAP, VST3; see [Paid Packages](#paid-packages)        |
| `mixlocker`                                                                    | 1.1.1                                                                                           | x86_64-linux, aarch64-darwin | AU (macOS), LV2 (Linux), VST3, and preset/data helper                               |
| `mt-power-drumkit-2`                                                           | 2.1.5.1                                                                                         | x86_64-linux, aarch64-darwin | VST3                                                                                |
| `neural-amp-modeler-lv2`                                                       | v0.2.5                                                                                          | All                          | LV2                                                                                 |
| `neural-amp-modeler-ui`                                                        | unstable-2026-06-07                                                                             | Linux                        | LV2 with X11 UI                                                                     |
| `neuralnote`                                                                   | 2.2.1                                                                                           | All                          | Standalone, AU (macOS), VST3                                                        |
| `overwitch`                                                                    | 2.2                                                                                             | Linux                        | JACK client and helpers; includes `nixosModules.overwitch`                          |
| `pianoteq`, `pianoteq-trial`                                                   | 9.3.1                                                                                           | All                          | Standard trial: standalone, AU (macOS), LV2 (Linux), VST3                           |
| `pianoteq-standard`, `pianoteq-stage`                                          | 9.3.1                                                                                           | All                          | Paid standalone, AU (macOS), LV2 (Linux), VST3; see [Paid Packages](#paid-packages) |
| `pulse-visualizer`                                                             | 1.3.9-50466f1-flake                                                                             | All                          | Standalone visualizer                                                               |
| `rubberband` (`rubberband-lv2` in overlay)                                     | 4.0.0                                                                                           | All                          | Library and audio plug-ins                                                          |
| `serum2`                                                                       | 2.1.5-beta-2026-10-31                                                                           | Linux                        | Serum 2 beta VST3                                                                   |
| `spice-oss`                                                                    | unstable-2026-06-16                                                                             | All                          | Standalone, AU (macOS), LV2 (Linux), VST3                                           |
| `spleeterpp`                                                                   | 0.2.1-unstable-2026-06-16                                                                       | x86_64-linux                 | Melissa support library                                                             |
| `tone3000-bin`                                                             | 0.0.14                                                                                           | All                        | Standalone, CLAP, LV2, VST3 (Linux); standalone, CLAP, VST3 (macOS)                  |
| `ultimate-vocal-remover-gui`                                                   | 6.0.3                                                                                           | All                          | Standalone source-separation GUI                                                    |
| `wineStagingPatched`                                                           | 11.23                                                                                           | Linux                        | Wine staging with the yabridge cursor fix                                           |
| `yabridgePatched`, `yabridgectlPatched`                                        | 5.1.1                                                                                           | x86_64-linux                 | Windows plug-in bridge and control tool                                             |

Wine staging is pinned to 11.23 with matching staging sources in `lib/patches/wine.nix`. The yabridge cursor fix is applied on top.

Ultimate Vocal Remover 6 uses Qt and keeps the `ultimate-vocal-remover-gui` command. It looks for models in `$XDG_DATA_HOME/ultimate-vocal-remover-gui/models` (by default `~/.local/share/ultimate-vocal-remover-gui/models`). Set `UVR_MODELS_DIR` to use another directory.

NeuralNote 2.2 uses muscriptor/ggml and downloads its transcription models from within the application. Its bundled soundfont is fetched and verified during the Nix build.

`neural-amp-modeler-ui` includes the Neural Amp Modeler DSP plugin, so installing `neural-amp-modeler-lv2` alongside it is supported but unnecessary.

See the [TONE3000 release notes](https://github.com/tone-3000/tone3000-plugin/releases/tag/v0.0.14). When upgrading from before 0.0.7, older presets with a block mix below 100% and non-default EQ or output gain may sound different because of the [0.0.7 routing changes](https://github.com/tone-3000/tone3000-plugin/releases/tag/v0.0.7).

`tone3000-bin` installs the standalone and plugins together. Launch the standalone with `tone3000` or `nix run .#tone3000-bin`, or use the TONE3000 application-menu entry on Linux. On macOS, the app is installed under `Applications/TONE3000.app`; the upstream macOS installer does not include LV2.

## Quick Start

Add the flake input:

```nix
{
  inputs.maxpkgs.url = "github:9Prestidigitator/maxpkgs";
}
```

Use the overlay if you want packages under `pkgs`:

```nix
{
  nixpkgs.config.allowUnfree = true;
  nixpkgs.overlays = [inputs.maxpkgs.overlays.default];

  environment.systemPackages = with pkgs; [
    bitwig6
    minimeters
    auburn-sounds-free
    pianoteq-trial
  ];
}
```

Or reference flake packages directly:

```nix
{
  environment.systemPackages = [
    inputs.maxpkgs.packages.${pkgs.system}.minimeters-demo
    inputs.maxpkgs.packages.${pkgs.system}.neuralnote
  ];
}
```

Useful CLI examples:

```sh
nix run github:9Prestidigitator/maxpkgs#minimeters-demo
nix run github:9Prestidigitator/maxpkgs#bitwig6
nix build github:9Prestidigitator/maxpkgs#auburn-sounds-free
```

## Guitar Pro 8

Add `pkgs.guitar-pro8` through the overlay, or use `nix run .#guitar-pro8`.
On macOS this opens the native universal app, installed under
`Applications/Guitar Pro 8.app`. The `guitar-pro8` command can also open score
files, for example `guitar-pro8 song.gp`.

The macOS package includes the full RSE soundbanks (about 923 MiB extracted).
The command-line launcher passes their Nix-store path to Guitar Pro, so no
separate soundbank installation is needed. Quit any already-running Guitar Pro
instance before first launching with `guitar-pro8`.

For launches directly from Finder, link the packaged banks into the vendor's
standard system location once after installing the package:

```sh
sudo "$(command -v guitar-pro8-install-soundbanks)"
```

This links `/Library/Application Support/Arobas Music/Soundbanks/com.arobas-music.soundbank.standard`
to the package output. The helper preserves existing soundbank installations
and unrelated symlinks. Run it again after upgrading or rolling back the package
to update its managed link. Keep the package installed in a Nix profile while
using this link so garbage collection retains its target.

On x86_64 Linux, `nix run .#guitar-pro8` (or `guitar-pro8-install` from your
profile) opens the Windows installer with Wine. Installation is interactive and
only happens when you run the helper. It defaults to
`${XDG_DATA_HOME:-$HOME/.local/share}/guitar-pro8/wine`; set `WINEPREFIX` to use an
existing prefix. For example:

```sh
WINEPREFIX="$HOME/Guitar Pro Wine" nix run .#guitar-pro8
```

The original installer is available at
`share/guitar-pro8/guitar-pro-8-setup.exe` in the package output for use with
your own Wine setup. The helper uses `wineWow64Packages.stable` by default;
`pkgs.guitar-pro8.override { wine = pkgs.wineWow64Packages.staging; }` selects a
different Wine package. After installation, launch the installed application
through that same Wine prefix; running the helper again opens the installer.

The Linux installer is the application-only download from Arobas Music's public
update feed. On Linux, use the vendor's full installer to install RSE soundbanks
separately in the same Wine prefix, or use MIDI playback.
See the [official soundbank installation instructions](https://support.guitar-pro.com/hc/en-us/articles/19088288716957-GP8-No-sound-during-playback-with-Guitar-Pro-8).
Normal trial/license activation applies. Wine compatibility and native macOS
runtime behavior have not been verified here.

Downloads are hash-pinned. The Windows fetcher obtains a fresh signed URL and
checks the expected version; macOS fetches the full vendor `.pkg` installer.
If either upstream download changes, update the version/hash or use
`overrideAttrs` to supply a matching local `src`. Update the macOS application through Nix rather than the in-app
updater, since its app bundle is in the read-only Nix store.

## Plugin Paths

Most DAWs need their plugin scan paths pointed at the active profile or system profile. On NixOS with `environment.systemPackages`, use:

| Format | System path                       |
| ------ | --------------------------------- |
| CLAP   | `/run/current-system/sw/lib/clap` |
| LV2    | `/run/current-system/sw/lib/lv2`  |
| VST2   | `/run/current-system/sw/lib/vst`  |
| VST3   | `/run/current-system/sw/lib/vst3` |

For Home Manager or user-profile installs, use the matching paths under `~/.nix-profile/lib` or `$HOME/.local/state/nix/profile/lib`.

On macOS, bundles are installed below the active profile at `Library/Audio/Plug-Ins/{CLAP,Components,LV2,VST,VST3}` and applications at `Applications`. Point DAWs that support custom scan locations there, or link the individual bundles into the corresponding directories under `~/Library/Audio/Plug-Ins`.

The Audio Assault packages also provide `amp-locker-install-data`, `drum-locker-install-data`, and `mix-locker-install-data`. Run the matching helper with permission to write `/Users/Shared/Audio Assault` before opening the plug-in.

## Apple Silicon vendor payloads

Source-built packages need no extra input on Apple Silicon. MiniMeters and Pianoteq are vendor binaries whose extracted macOS payloads must be supplied locally. Serum 2 is currently packaged only for Linux. A `.pkg` can be expanded with `pkgutil --expand-full Installer.pkg destination`.

```nix
let
  minimetersMac = (inputs.maxpkgs.packages.aarch64-darwin.minimeters.override {
    darwinDemoSrc = /path/to/extracted-minimeters-demo;
    darwinPaidSrc = /path/to/extracted-minimeters-full;
  });

  pianoteqMac = (inputs.maxpkgs.packages.aarch64-darwin.pianoteq.override {
    darwinSources = {
      "standard-trial" = /path/to/extracted-pianoteq-trial;
      standard = /path/to/extracted-pianoteq-standard;
      stage = /path/to/extracted-pianoteq-stage;
    };
  });
in {
  environment.systemPackages = [
    minimetersMac.demo
    pianoteqMac.trial
  ];
}
```

## Overwitch Module

The Overwitch NixOS module installs the package, adds the udev rules, and starts the user service after PipeWire:

```nix
{
  imports = [inputs.maxpkgs.nixosModules.overwitch];

  services.overwitch.enable = true;
}
```

## Paid Packages

Paid binaries are not redistributed. Purchase them yourself, then provide the matching archive hash when overriding the package. Hashes are safe in Nix code; credentials and license keys are not. A built paid package is still stored in the Nix store.

> [!NOTE]
> The paid package paths are untested here.

### Configure a package

```nix
{pkgs, ...}: let
  minimetersPaid = pkgs.minimeters.override {
    paidHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  };

  auburnPaid = pkgs.auburn-sounds.override {
    fullHashes = {
      selene = "sha256-BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB=";
      "inner-pitch" = "sha256-CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC=";
    };
  };

  pianoteqPaid = pkgs.pianoteq.override {
    hashes = {
      standard_9 = "sha256-DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD=";
      stage_9 = "sha256-EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE=";
    };
  };
in {
  environment.systemPackages = [
    minimetersPaid.full
    auburnPaid.selene.full
    pianoteqPaid.standard
  ];
}
```

### Local archives: MiniMeters and Auburn Sounds

Download the archive from the vendor, calculate its SRI hash, and add it to the store before building:

```sh
nix hash file --type sha256 --sri ~/Downloads/ARCHIVE.zip
nix-store --add-fixed sha256 ~/Downloads/ARCHIVE.zip
```

Use that hash as `minimeters.paidHash` or the relevant `auburn-sounds.fullHashes` entry. On Linux, MiniMeters uses `minimeters-linux.zip` on x86_64 and `minimeters-linux-arm64.zip` on ARM. Apple Silicon MiniMeters instead uses `darwinPaidSrc` as shown above. Auburn Sounds uses the product's multi-platform `*-FULL-<version>.zip` archive. The free editions need no override; `inner-pitch-full` is a convenient alias for the paid Inner Pitch edition.

### Pianoteq Standard and Stage

`pianoteq` and `pianoteq-trial` are the public Standard trial. On Linux, the paid packages download from your Modartt account using `NIX_MODARTT_USERNAME` and `NIX_MODARTT_PASSWORD` in the local Nix daemon environment, then need the resulting hash in the `hashes` override above. Apple Silicon packages use the extracted `darwinSources` payloads shown above.

Keep these credentials in a secret-manager-generated `EnvironmentFile` for `nix-daemon`, outside the Nix store. Use only trusted local builders and do not use remote builders or public binary caches for these builds. After updating the environment file, restart `nix-daemon`.

## Inspirations

- [audio.nix](https://github.com/polygon/audio.nix)
- [nix-gaming](https://github.com/fufexan/nix-gaming)
- The upstream developers and vendors linked in the package table above.

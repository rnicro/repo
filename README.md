# rnicro Void packages

Custom XBPS source packages for Void Linux x86_64.

## C library targets

All packages are built for both libc, though the browser packages intentionally target different C libraries: **LibreWolf** is built for musl only, **Helium** is packaged for glibc only.

## Packages

| Package | Description |
| --- | --- |
| [aria2](srcpkgs/aria2/) | Command-line download utility |
| [brightnessctl](srcpkgs/brightnessctl/) | Brightness and LED control |
| [dwl](srcpkgs/dwl/) | Dynamic window manager for Wayland |
| [foot](srcpkgs/foot/) | Lightweight Wayland terminal emulator |
| [fuzzel](srcpkgs/fuzzel/) | Wayland-native application launcher and fuzzy finder |
| [helium](srcpkgs/helium/) | Privacy-focused Chromium-based browser (glibc, prebuilt binary) |
| [labwc](srcpkgs/labwc/) | Wayland window-stacking compositor |
| [librewolf](srcpkgs/librewolf/) | Privacy-focused Firefox-based browser (musl) |
| [linux7.3](srcpkgs/linux7.3/) | Custom Linux kernel and headers |
| [mew](srcpkgs/mew/) | Efficient dynamic menu for Wayland |
| [shoin](srcpkgs/shoin/) | Terminal Markdown editor |
| [swayidle](srcpkgs/swayidle/) | Idle management daemon for Wayland |
| [wawa](srcpkgs/wawa/) | Simple Wayland wallpaper setter |
| [wlock](srcpkgs/wlock/) | Minimal ext-session-lock screen locker |
| [wlroots0.20](srcpkgs/wlroots0.20/) | Modular Wayland compositor library |
| [wlsunset](srcpkgs/wlsunset/) | Wayland colour-temperature utility |
| [yambar](srcpkgs/yambar/) | Modular Wayland status panel |

## Build downloads

Run the **Build Void packages** workflow and select a package set and libc target. A successful run uploads one raw `.tar.xz` workflow artifact without ZIP wrapping; download it from the run's **Artifacts** section. All selected `.xbps` packages are stored together at the archive root, regardless of ABI. Choosing **both** includes both glibc and musl builds in that same archive. The archive contains only the `.xbps` files and `SHA256SUMS`, which lists an individual SHA-256 checksum for every package file. No README file is included in the archive.

## Target

Source-built packages use `-march=skylake` where supported. The custom `linux7.3` kernel configuration and system tuning target the Intel Core i3-6100U (Skylake).

See the [device profile](docs/target-device.md) for hardware-specific details.

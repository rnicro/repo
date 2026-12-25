# rnicro Void packages

Custom XBPS templates for Void Linux `x86_64-musl`.

## Packages

| Package | Description |
| --- | --- |
| [aria2](srcpkgs/aria2/) | Command-line download utility |
| [brightnessctl](srcpkgs/brightnessctl/) | Brightness and LED control |
| [foot](srcpkgs/foot/) | Lightweight Wayland terminal emulator |
| [fuzzel](srcpkgs/fuzzel/) | Wayland-native application launcher and fuzzy finder |
| [labwc](srcpkgs/labwc/) | Wayland window-stacking compositor |
| [librewolf](srcpkgs/librewolf/) | Privacy-focused Firefox-based browser |
| [linux7.3](srcpkgs/linux7.3/) | Custom Linux kernel and headers |
| [shoin](srcpkgs/shoin/) | Terminal Markdown editor |
| [wawa](srcpkgs/wawa/) | Simple Wayland wallpaper setter |
| [wlock](srcpkgs/wlock/) | Minimal ext-session-lock screen locker |
| [wlroots0.20](srcpkgs/wlroots0.20/) | Modular Wayland compositor library |
| [wlsunset](srcpkgs/wlsunset/) | Wayland colour-temperature utility |
| [yambar](srcpkgs/yambar/) | Modular Wayland status panel |

This is a curated overview, not a complete template list. The package set supported by automated builds and `maint/build-package.sh` is defined in [`maint/packages`](maint/packages).

## Target

Packages target the Intel Core i3-6100U (Skylake) on Void Linux `x86_64-musl`.

Packages use `-march=skylake` where supported. The custom `linux7.3` kernel configuration and system tuning target the `target device`.

See the [device profile](docs/target-device.md) for hardware-specific details.

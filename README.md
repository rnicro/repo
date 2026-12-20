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
| [wlroots0.20](srcpkgs/wlroots0.20/) | Modular Wayland compositor library |
| [wlsunset](srcpkgs/wlsunset/) | Wayland colour-temperature utility |
| [yambar](srcpkgs/yambar/) | Modular Wayland status panel |

Only packages in this table are wired into the build workflow. Historical or unmaintained templates remain under `srcpkgs/` for reference and are excluded from the workflow and manual build helper.

## Metrolist

The upstream Linux desktop release (`14.2.0`) is a glibc-targeted AppImage. Its template is retained at [srcpkgs/metrolist](srcpkgs/metrolist/) but marked broken until a musl-compatible desktop build is available.

## Target

Packages target the Intel Core i3-6100U (Skylake) on Void Linux `x86_64-musl`.

Where supported, packages use `-march=skylake`. The custom `linux7.3` kernel configuration and tuning target the Intel Skylake reference hardware.

See the [device profile](docs/target-device.md) for hardware-specific details.

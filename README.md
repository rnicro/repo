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
| [mew](srcpkgs/mew/) | Efficient dmenu-like dynamic menu for Wayland |
| [muguk](srcpkgs/muguk/) | Minimal MuPDF document reader for Wayland |
| [shoin](srcpkgs/shoin/) | Terminal Markdown editor |
| [swayidle](srcpkgs/swayidle/) | Wayland idle management daemon |
| [tsubu](srcpkgs/tsubu/) | Daemonless one-shot notifications for Wayland |
| [wawa](srcpkgs/wawa/) | Simple Wayland wallpaper setter |
| [wgamma](srcpkgs/wgamma/) | One-shot contrast, brightness and gamma control |
| [widle](srcpkgs/widle/) | Run a command upon becoming idle |
| [wlock](srcpkgs/wlock/) | Minimal ext-session-lock screen locker |
| [wlroots0.20](srcpkgs/wlroots0.20/) | Modular Wayland compositor library |
| [wlsunset](srcpkgs/wlsunset/) | Wayland colour-temperature utility |
| [wob](srcpkgs/wob/) | Lightweight Wayland overlay progress bar |
| [wtw](srcpkgs/wtw/) | Simple text widget for wlroots |
| [yambar](srcpkgs/yambar/) | Modular Wayland status panel |

*Not every template is listed here: stale or unmaintained packages are omitted.

**Packaging notes**
- `wlock` is installed setuid-root by upstream so it can read the shadow file. Review this privilege requirement before installing it.
- `tsubu`, `wgamma` and `wtw` install their upstream `LICENSE` files; their specific license identifiers have not yet been independently confirmed.
- `ume` is retained as a disabled template only. Its supplied source snapshot has no license or redistribution grant, so it is excluded from builds and artifacts.

## Target

Packages target the Intel Core i3-6100U (Skylake) on Void Linux `x86_64-musl`.

Packages using `-march=skylake`. The custom `linux7.3` kernel configuration and system tuning target the `target device`.

See the [device profile](docs/target-device.md) for hardware-specific details.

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
| [limusic](srcpkgs/limusic/) | Native Rust/Tauri YouTube Music desktop client |
| [linux7.3](srcpkgs/linux7.3/) | Custom Linux kernel and headers |
| [metrolist](srcpkgs/metrolist/) | Material Design YouTube Music desktop client (glibc x86_64 only) |
| [mew](srcpkgs/mew/) | Efficient dmenu-like dynamic menu for Wayland |
| [muguk](srcpkgs/muguk/) | Minimal MuPDF document reader for Wayland |
| [shoin](srcpkgs/shoin/) | Terminal Markdown editor |
| [swayidle](srcpkgs/swayidle/) | Wayland idle management daemon |
| [tsubu](srcpkgs/tsubu/) | Daemonless one-shot notifications for Wayland |
| [ume](srcpkgs/ume/) | Terminal file manager using libvaxis |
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

## Packaging notes

- **Metrolist** is an upstream glibc x86_64 AppImage with a glibc 2.39+ requirement. It is intentionally excluded from the musl Actions matrix. Build it only against a glibc `x86_64` Void build tree with `XBPS_TARGET_ARCH=x86_64 bash maint/build-package.sh metrolist /path/to/void-packages`.
- **Limusic** is also a glibc `x86_64` exception and is excluded from the musl Actions matrix. Build its source package with `XBPS_TARGET_ARCH=x86_64 bash maint/build-package.sh limusic /path/to/void-packages`.
- **Limusic** is built from its pinned Rust/Tauri source release for glibc `x86_64`; the stable release pins V8 130.0.7, whose published Linux static archive is GNU/glibc rather than musl. It links to system WebKitGTK 4.1 and mpv libraries.
- **Ume** uses `custom:personal-use` as local package metadata because the pinned upstream snapshot has no license file or redistribution grant. That label does not relicense the source or grant redistribution rights; keep the resulting package private unless upstream permission is obtained.
- **wlock** is installed setuid-root by upstream so it can read the shadow file. Review this privilege requirement before installing.
- **tsubu**, **wgamma** and **wtw** package their upstream license files; their precise SPDX identifiers have not been confirmed.

## Target

Most templates target the Intel Core i3-6100U (Skylake) on Void Linux `x86_64-musl`. Limusic and Metrolist are glibc `x86_64` exceptions described above.

Packages use `-march=skylake` where supported. The custom `linux7.3` kernel configuration and system tuning target the `target device`.

See the [device profile](docs/target-device.md) for hardware-specific details.

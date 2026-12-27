# rnicro Void packages

Custom XBPS source packages for Void Linux on x86_64, with separate glibc and musl builds.

## C library targets

Void uses **`x86_64`** for glibc and **`x86_64-musl`** for musl. Choose glibc, musl, or both in **Actions → Build Void packages → Run workflow**. The default remains musl.

The browser packages intentionally target different C libraries:

- **LibreWolf** is built for `x86_64-musl` only.
- **Helium** is packaged for `x86_64` (glibc) only, using the upstream prebuilt Linux release archive. Chromium is not compiled in this repository's GitHub Actions builds.

These are separate browser choices for their respective libc environments; their packages are not interchangeable between glibc and musl systems.

## Packages

| Package | Description |
| --- | --- |
| [aria2](srcpkgs/aria2/) | Command-line download utility |
| [brightnessctl](srcpkgs/brightnessctl/) | Brightness and LED control |
| [foot](srcpkgs/foot/) | Lightweight Wayland terminal emulator |
| [fuzzel](srcpkgs/fuzzel/) | Wayland-native application launcher and fuzzy finder |
| [helium](srcpkgs/helium/) | Privacy-focused Chromium-based browser (glibc) |
| [labwc](srcpkgs/labwc/) | Wayland window-stacking compositor |
| [librewolf](srcpkgs/librewolf/) | Privacy-focused Firefox-based browser (musl) |
| [linux7.3](srcpkgs/linux7.3/) | Custom Linux kernel and headers |
| [shoin](srcpkgs/shoin/) | Terminal Markdown editor |
| [swayidle](srcpkgs/swayidle/) | Idle management daemon for Wayland |
| [wawa](srcpkgs/wawa/) | Simple Wayland wallpaper setter |
| [wlock](srcpkgs/wlock/) | Minimal ext-session-lock screen locker |
| [wlroots0.20](srcpkgs/wlroots0.20/) | Modular Wayland compositor library |
| [wlsunset](srcpkgs/wlsunset/) | Wayland colour-temperature utility |
| [yambar](srcpkgs/yambar/) | Modular Wayland status panel |

## Target

Source-built packages use `-march=skylake` where supported. The custom `linux7.3` kernel configuration and system tuning target the Intel Core i3-6100U (Skylake).

See the [device profile](docs/target-device.md) for hardware-specific details.

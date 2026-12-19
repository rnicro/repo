# rnicro Void packages

Custom XBPS templates for Void Linux `x86_64-musl`.

## Packages

| Package | Description |
| --- | --- |
| [aria2](srcpkgs/aria2/) | Command-line download utility |
| [brightnessctl](srcpkgs/brightnessctl/) | Brightness and LED control |
| [dwl](srcpkgs/dwl/) | Custom wlroots-based Wayland compositor |
| [foot](srcpkgs/foot/) | Lightweight Wayland terminal emulator |
| [fuzzel](srcpkgs/fuzzel/) | Wayland-native application launcher and fuzzy finder |
| [labwc](srcpkgs/labwc/) | Wayland window-stacking compositor |
| [librewolf](srcpkgs/librewolf/) | Privacy-focused Firefox-based browser |
| [linux7.3](srcpkgs/linux7.3/) | Custom Linux kernel and headers |
| [wlroots0.20](srcpkgs/wlroots0.20/) | Modular Wayland compositor library (Xwayland disabled) |
| [tofi](srcpkgs/tofi/) | Wayland application launcher |
| [velotype](srcpkgs/velotype/) | Native Markdown editor |
| [wawa](srcpkgs/wawa/) | Simple Wayland wallpaper setter |
| [wlsunset](srcpkgs/wlsunset/) | Wayland colour-temperature utility |

*all packages are not listed because they are stale or not maintained.

## Target

Packages use `-march=skylake` and target the Intel Core i3-6100U on Void Linux `x86_64-musl`.

The wlroots stack is built with DRM + libinput + GLES2 only. X11 backend, Xwayland, XCB helpers and Vulkan renderer are disabled. Labwc is configured without Xwayland. LibreWolf is configured for GTK3 Wayland-only; its PulseAudio protocol client is retained for PipeWire's `pipewire-pulse` compatibility service.

See the [device profile](docs/target-device.md) for hardware-specific details.

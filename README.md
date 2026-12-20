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
| [manuscript](srcpkgs/manuscript/) | GNOME-native Markdown reader and editor |
| [noctalia](srcpkgs/noctalia/) | Customizable Wayland desktop shell |
| [scribe](srcpkgs/scribe/) | GTK4 Markdown editor with live rendering |
| [sfwbar](srcpkgs/sfwbar/) | Flexible taskbar for Wayland compositors |
| [shoin](srcpkgs/shoin/) | Terminal Markdown editor |
| [tofi](srcpkgs/tofi/) | Wayland application launcher |
| [velotype](srcpkgs/velotype/) | Native Markdown editor |
| [wawa](srcpkgs/wawa/) | Simple Wayland wallpaper setter |
| [wlroots0.20](srcpkgs/wlroots0.20/) | Modular Wayland compositor library |
| [wlsunset](srcpkgs/wlsunset/) | Wayland colour-temperature utility |
| [yambar](srcpkgs/yambar/) | Modular Wayland status panel |

## Target

Packages target the Intel Core i3-6100U (Skylake) on Void Linux `x86_64-musl`.

The wlroots stack is built with the DRM + libinput backends and GLES2 renderer. The X11 backend, Xwayland, and `xcb-errors` support are disabled. The optional Vulkan renderer is also disabled to keep the compositor's graphics stack smaller; it can be enabled separately for testing. Labwc and dwl are built without Xwayland. LibreWolf uses GTK3 Wayland-only; its PulseAudio protocol client is retained for PipeWire's `pipewire-pulse` compatibility service.

See the [device profile](docs/target-device.md) for hardware-specific details.

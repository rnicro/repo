# rnicro Void packages

Custom XBPS source packages for Void Linux `x86_64-musl`.

## Packages

| Package | Description |
| --- | --- |
| [aria2](srcpkgs/aria2/) | Command-line download utility |
| [brightnessctl](srcpkgs/brightnessctl/) | Brightness and LED control |
| [dwl](srcpkgs/dwl/) | Custom wlroots-based Wayland compositor |
| [foot](srcpkgs/foot/) | Lightweight Wayland terminal emulator |
| [labwc](srcpkgs/labwc/) | Wayland stacking compositor |
| [librewolf](srcpkgs/librewolf/) | Privacy-focused Firefox-based browser |
| [linux7.3](srcpkgs/linux7.3/) | Custom Linux kernel and headers |
| [manuscript](srcpkgs/manuscript/) | Native GNOME Markdown reader and editor |
| [noctalia](srcpkgs/noctalia/) | Wayland desktop shell |
| [scribe](srcpkgs/scribe/) | Native GNOME Markdown editor with live rendering |
| [shoin](srcpkgs/shoin/) | Terminal Markdown editor with modal editing |
| [tofi](srcpkgs/tofi/) | Wayland application launcher |
| [velotype](srcpkgs/velotype/) | Native Markdown editor |
| [wawa](srcpkgs/wawa/) | Simple Wayland wallpaper setter |
| [wlsunset](srcpkgs/wlsunset/) | Wayland colour-temperature utility |

## Target

Packages using `-march=skylake` require an Intel Skylake-compatible CPU. The custom `linux7.3` kernel configuration and system tuning target the HP Pavilion x360 T0Y58PA.

See the [device profile](docs/hp-pavilion-x360-t0y58pa.md) for hardware-specific details.

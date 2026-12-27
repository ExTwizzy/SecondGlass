<div align="center">

# 🖥️ SecondGlass

### Give your old Android device a second life as a PC monitor

[![Downloads](https://img.shields.io/github/downloads/ExTwizzy/SecondGlass/total?style=for-the-badge&color=2ea44f)](https://github.com/ExTwizzy/SecondGlass/releases)
[![Stars](https://img.shields.io/github/stars/ExTwizzy/SecondGlass?style=for-the-badge&color=f5c518)](https://github.com/ExTwizzy/SecondGlass/stargazers)
[![Release](https://img.shields.io/github/v/release/ExTwizzy/SecondGlass?style=for-the-badge)](https://github.com/ExTwizzy/SecondGlass/releases/latest)

![Android](https://img.shields.io/badge/Android-4.0%2B-3DDC84?logo=android&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D4)
![Linux](https://img.shields.io/badge/Debian-X11-A81D33?logo=debian&logoColor=white)

**English** · [Polski](READMEPL.md)

[**⬇ Download the latest release**](https://github.com/ExTwizzy/secondglass/releases/latest)

</div>

---

## ✨ Features

| | |
|---|---|
| 📡 **Wi-Fi or USB** | Stream over your local network or through ADB |
| 🔍 **Auto discovery** | The computer finds your device, no IP typing needed in most networks |
| 🔐 **PIN pairing** | The device shows a 6-digit PIN you enter on the computer |
| 📱 **Full screen** | Aspect ratio preserved, screen stays awake |
| 🖱️ **Mouse cursor** | The pointer is visible on the second screen |

## 📱 Android

1. Download the APK from the latest release.
2. Allow installation from unknown sources and install it.
3. Open the app and keep the PIN screen visible.

For USB, enable **Developer options → USB debugging** and accept the prompt on the device.

## 🪟 Windows

1. Download `windows.zip`, unpack it and run `DrugiMonitor.exe`.
2. Allow access on **private** networks if the firewall asks.
3. Choose the screen and the device (**Search**), enter the PIN, click **Connect**.

If the device is not listed, type its IP address manually. For USB, `adb` must be on your `PATH` or next to the `.exe`.

**Extended desktop:** install [Virtual Display Driver](https://github.com/VirtualDrivers/Virtual-Display-Driver), press `Win + P` → **Extend**, restart SecondGlass and select the virtual screen.

## 🐧 Linux (Debian, X11)

```bash
sudo apt install python3-venv adb libxfixes3 x11-xserver-utils xcvt
python3 -m venv ~/drugi-env
~/drugi-env/bin/pip install mss pillow
~/drugi-env/bin/python drugi-monitor.py
```

> Wayland is not supported. Choose an **Xorg** session on the login screen.

| Option | Description |
|---|---|
| `-m 2` | Screen to stream |
| `-q 60` | JPEG quality (lower is faster) |
| `--extend HDMI-1` | Try to enable an unused output |
| `--size 1280x800` | Resolution used with `--extend` |

**Extended desktop** depends on your hardware. Use an HDMI dummy plug, `--extend`, or force a free output with a kernel parameter such as `video=VGA-1:1280x800@60e`.

## 🛠️ Build from source

```bash
mcs -target:winexe -r:System.Windows.Forms.dll -r:System.Drawing.dll windows/Server.cs
```

Android sources are in `android/` (build with `javac`, `dx`, `aapt`, `apksigner`). The Linux app is a single Python file in `linux/`.

## ⚠️ Limitations

- JPEG streaming: fine for documents, chats and dashboards, not for games or video.
- No audio and no touch input.
- Traffic is **not encrypted**. Use trusted networks only.
- Early project with limited testing. Bug reports are welcome in [Issues](https://github.com/OWNER/secondglass/issues).

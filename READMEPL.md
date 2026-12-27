<div align="center">

# 🖥️ SecondGlass

### Daj staremu Androidowi drugie życie jako monitor komputera

[![Pobrania](https://img.shields.io/github/downloads/ExTwizzy/secondglass/total?style=for-the-badge&color=2ea44f&label=pobrania)](https://github.com/ExTwizzy/secondglass/releases)
[![Gwiazdki](https://img.shields.io/github/stars/ExTwizzy/secondglass?style=for-the-badge&color=f5c518&label=gwiazdki)](https://github.com/ExTwizzy/secondglass/stargazers)
[![Wydanie](https://img.shields.io/github/v/release/ExTwizzy/secondglass?style=for-the-badge&label=wydanie)](https://github.com/ExTwizzy/secondglass/releases/latest)

![Android](https://img.shields.io/badge/Android-4.0%2B-3DDC84?logo=android&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D4)
![Linux](https://img.shields.io/badge/Debian-X11-A81D33?logo=debian&logoColor=white)

[English](README.md) · **Polski**

[**⬇ Pobierz najnowsze wydanie**](https://github.com/ExTwizzy/secondglass/releases/latest)

</div>

---

## ✨ Funkcje

| | |
|---|---|
| 📡 **Wi-Fi lub USB** | Przesyłanie przez sieć lokalną albo przez ADB |
| 🔍 **Wykrywanie urządzeń** | Komputer sam znajduje telefon, w większości sieci bez wpisywania IP |
| 🔐 **Parowanie PIN-em** | Urządzenie pokazuje 6-cyfrowy PIN, który wpisujesz na komputerze |
| 📱 **Pełny ekran** | Zachowane proporcje, ekran nie gaśnie |
| 🖱️ **Kursor myszy** | Wskaźnik widoczny na drugim ekranie |

## 📱 Android

1. Pobierz plik APK z najnowszego wydania.
2. Zezwól na instalację z nieznanych źródeł i zainstaluj.
3. Otwórz aplikację i zostaw ekran z PIN-em.

Do USB włącz **Opcje programisty → Debugowanie USB** i zaakceptuj pytanie na urządzeniu.

## 🪟 Windows

1. Pobierz `windows.zip`, rozpakuj i uruchom `DrugiMonitor.exe`.
2. Jeśli zapora zapyta, zezwól na sieci **prywatne**.
3. Wybierz ekran i urządzenie (**Szukaj**), wpisz PIN i kliknij **Połącz**.

Jeśli urządzenia nie ma na liście, wpisz jego IP ręcznie. Do USB program `adb` musi być w `PATH` lub obok pliku `.exe`.

**Rozszerzony pulpit:** zainstaluj [Virtual Display Driver](https://github.com/VirtualDrivers/Virtual-Display-Driver), naciśnij `Win + P` → **Rozszerz**, uruchom SecondGlass ponownie i wybierz wirtualny ekran.

## 🐧 Linux (Debian, X11)

```bash
sudo apt install python3-venv adb libxfixes3 x11-xserver-utils xcvt
python3 -m venv ~/drugi-env
~/drugi-env/bin/pip install mss pillow
~/drugi-env/bin/python drugi-monitor.py
```

> Wayland nie jest obsługiwany. Na ekranie logowania wybierz sesję **Xorg**.

| Opcja | Opis |
|---|---|
| `-m 2` | Przesyłany ekran |
| `-q 60` | Jakość JPEG (mniej = szybciej) |
| `--extend HDMI-1` | Próba włączenia nieużywanego wyjścia |
| `--size 1280x800` | Rozdzielczość dla `--extend` |

**Rozszerzony pulpit** zależy od sprzętu. Użyj zaślepki HDMI, `--extend` albo wymuś wolne wyjście parametrem jądra, np. `video=VGA-1:1280x800@60e`.

## 🛠️ Budowanie ze źródeł

```bash
mcs -target:winexe -r:System.Windows.Forms.dll -r:System.Drawing.dll windows/Server.cs
```

Źródła Androida są w `android/` (budowanie: `javac`, `dx`, `aapt`, `apksigner`). Aplikacja linuksowa to jeden plik Pythona w `linux/`.

## ⚠️ Ograniczenia

- Obraz JPEG: dobry do dokumentów, czatów i paneli, nie do gier ani filmów.
- Brak dźwięku i obsługi dotyku.
- Transmisja **nie jest szyfrowana**. Używaj tylko w zaufanej sieci.
- Młody projekt, słabo przetestowany. Błędy zgłaszaj w [Issues](https://github.com/OWNER/secondglass/issues).

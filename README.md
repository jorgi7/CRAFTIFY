# CRAFTIFY

A light Spotify player built in Rust, for Windows, Mac and Linux.

> ⚠️ **It only works if you have Spotify Premium.** ⚠️

> 🧪 **All of Craftify is still in beta, on every system.** Found a bug? Message me on Discord: **@8ga6**

<h3 align="center">Choose your operating system</h3>
<p align="center">
<a href="https://github.com/jorgi7/CRAFTIFY/releases/latest/download/CRAFTIFY.zip"><img src="docs/os/windows.svg" width="200" alt="Download for Windows"></a>
<a href="#macos-with-an-apple-chip"><img src="docs/os/mac.svg" width="200" alt="Install on Mac"></a>
<a href="#linux"><img src="docs/os/linux.svg" width="200" alt="Install on Linux"></a>
</p>

[Leia em português](README.pt-BR.md)

![Home screen](docs/en/home.png)

## What it does

- **Plays your Spotify:** search, playlists, liked songs, queue and device switching.
- **Synced lyrics:** they follow the song and light up as it plays. Lyrics come from [LRCLIB](https://lrclib.net).
- **Equalizer per device:** one setting for your headphones, another for your speakers. It switches by itself.
- **Quick search:** press `Ctrl` `Alt` `B` in any program, type, hit `Enter`, and the song plays.
- **Playlist tools:** search inside a playlist, sort it, drag songs around and find duplicates.
- **DJ desk:** two decks to mix and record music files from your own PC.
- **Performance mode:** closes the main window and leaves a small bar, with the music still playing. In the demo test it dropped to about 11 MB of RAM in use.
- **Mini player:** a small window that stays on top.
- **13 themes:** or make your own, with your colors and your photo.

| Synced lyrics | Themes |
| --- | --- |
| ![Synced lyrics](docs/en/lyrics.png) | ![Themes](docs/en/themes.png) |

![DJ desk with two decks](docs/en/dj.png)

The screenshots use made-up songs and artists.

## Light on RAM

Made for people who listen while they play. Turn on performance mode and CRAFTIFY gives almost all of its memory back to your game.

| | RAM in use |
| --- | --- |
| Main window open | about 290 MB |
| Performance mode, right after turning it on | 40 to 60 MB |
| Performance mode, after 35 seconds | **about 11 MB** |

Measured on Windows 11 in demo mode, adding up every process of the app. "In use" is the physical memory it holds at that moment. Windows still keeps about 400 MB reserved for it, which can go to the page file. Demo mode does not stream real songs, so expect somewhat higher numbers in daily use.

It also has a game mode: when a full-screen game is in front, the animations stop and the CPU use falls to about 1%.

## What you need

- Windows 11, a Mac (Apple chip or Intel) or a 64-bit Linux PC. It should open on Windows 10 too, but nobody has tested it yet, and the equalizer and the bars may not work there
- Spotify **Premium**
- A free Client ID from the [Spotify developer dashboard](https://developer.spotify.com/dashboard)

## Install

Pick your system. Each one has its download, the steps and the video.

| System | Download | Steps and video |
| --- | --- | --- |
| **Windows 11** (Windows 10: not tested) | [`CRAFTIFY.zip`](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/CRAFTIFY.zip) | [See](#windows) |
| **macOS, Apple chip** (M1 to M5) | [`Craftify-mac.zip`](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-mac.zip) | [See](#macos-with-an-apple-chip) |
| **macOS, Intel** | [`Craftify-mac-intel.tar.gz`](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-mac-intel.tar.gz) | [See](#macos-with-intel) |
| **Linux**, 64-bit | [`Craftify-linux.tar.gz`](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-linux.tar.gz) | [See](#linux) |

Not sure which chip your Mac has? Click the apple in the corner of the screen, then **About This Mac**.

---

### Windows

1. Download [`CRAFTIFY.zip`](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/CRAFTIFY.zip).
2. Take `Craftify.exe` out of the zip and put it in a folder of yours.
3. Open it. Windows may warn about an unknown publisher, because the app has no paid signature. If you got it from this page, choose **More info** and then **Run anyway**.
4. Sign in with your Spotify, as in the video or in [Signing in](#signing-in).

**🎬 Windows video: how to sign in** (46 seconds, with sound)

https://github.com/user-attachments/assets/d42c975a-ec63-4d71-a8e6-bc45311ccf2b

Video not opening? [Download it](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/how-to-sign-in.mp4).

---

### macOS with an Apple chip

For M1, M2, M3, M4 and M5, with macOS 13 or newer.

1. Download and open [`Craftify-mac.zip`](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-mac.zip).
2. Drag **Craftify** to **Applications** and open it.
3. Follow the video or the [written tutorial](docs/TUTORIAL-MAC.md). They cover the Mac security warning and how to turn on the sound.

**🎬 Mac video: from install to the first song** (1 minute, in Portuguese)

https://github.com/user-attachments/assets/0c666d0c-097d-4dc6-baec-38f2167b8076

Video not opening? [Download it](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/tutorial-mac.mp4).

---

### macOS with Intel

For macOS 11 or newer. The Spotify player used by the new version only exists for Apple chips, so here Craftify is version 0.3.0, which opens in a [Google Chrome](https://www.google.com/chrome/) window. It has search, playlists, lyrics, themes and the Spotify deck, but no equalizer, no desk for your own files, no mini player and no global shortcuts.

1. Install [Google Chrome](https://www.google.com/chrome/).
2. Open **Terminal** and paste:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-mac-intel.tar.gz | tar xz -C /Applications && open /Applications/Craftify.app
```

3. Sign in with your Spotify, as in [Signing in](#signing-in). The [Windows video](#windows) works for you too: the sign-in screen is the same.

---

### Linux

For 64-bit Intel and AMD PCs.

#### 1. Install what it needs

On **Arch**:

```sh
sudo pacman -S --needed webkit2gtk-4.1 libpulse libayatana-appindicator
```

> [!WARNING]
> **On Arch, don't run `pacman -Syu` just to install Craftify.** It updates your whole system. One PC ended up with scrambled text in its bar and, after a restart, a black screen, because Hyprland 0.57 no longer reads `hyprland.conf`. The command here installs **only what is missing**. If `pacman` shows a huge list, answer `n`.
>
> If you get a 404 error, your package list is old: update your system another day, with time and a copy of your settings, then come back. Don't use `pacman -Sy` with a package name, because it mixes versions.

On **Ubuntu** or **Debian**:

```sh
sudo apt install libwebkit2gtk-4.1-0 pulseaudio-utils libayatana-appindicator3-1
```

#### 2. Install Craftify

Without `sudo`:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-linux.tar.gz | tar xz -C /tmp && /tmp/craftify --install
```

> [!IMPORTANT]
> **Bars not moving, or an equalizer that changes nothing?** That was a bug in 0.4.0 with PipeWire, fixed in **0.4.1**. So was the see-through window on NVIDIA cards. When Craftify shows the new version message, click **Update now**. Or quit it completely with `~/.local/bin/craftify --quit` and run the command above again. Your sign-in and settings stay.

#### 3. Open it and sign in

Open **Craftify** from your app menu and follow the video or the [written tutorial](docs/TUTORIAL-LINUX.md).

> **Have an NVIDIA card and the window is see-through or half-drawn?** [Here is the fix](docs/TUTORIAL-LINUX.md#see-through-or-half-drawn-window-nvidia).

**🎬 Linux video: from install to the first song** (1 minute, in Portuguese)

https://github.com/user-attachments/assets/83693ec0-b90e-4854-a110-2ce37f90be61

Video not opening? [Download it](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/tutorial-linux.mp4).

---

### What is different on Apple chip Macs and Linux

It is the same Craftify, as a real app, without Chrome: equalizer, full DJ desk, mini player, quick search, shortcuts and performance mode. Two things are different:

- The sound comes from **Soloist**, a player made by Spotify that Craftify downloads for you. The first time, you create a free key and connect from the Spotify app. After that, everything is picked on your computer.
- On Linux with **Wayland**, global shortcuts are created in your system settings, and the system decides where windows go.

The memory numbers above are for Windows.

## Updates

When a new version comes out, Craftify shows a message with what changed. Click **Update now** and it downloads the new version, checks its signature and opens again by itself.

It works on Windows, Linux and Apple chip Macs. On a Mac, the system may ask for the sound permission again after an update. Intel Macs stay on 0.3.0 and don't get the message, and anyone with 0.1.0 on Windows needs to download the new version by hand once.

To look for updates, Craftify asks this GitHub page when it opens and every 6 hours.

## Signing in

1. Open the dashboard above and create an app.
2. On the CRAFTIFY sign-in screen, open **Use my own Client ID** and follow the steps. It shows the exact address to paste into your Spotify app.
3. Copy the **Client ID**, paste it into CRAFTIFY and sign in on Spotify's own page.

The [Windows video](#windows) shows each of these steps.

Never share your **Client Secret**. CRAFTIFY does not ask for it, and your password is only typed on Spotify's page.

## Uninstalling

On every system, your music and your DJ desk mixes stay, and you choose whether to keep your sign-in and settings.

<details>
<summary><b>Windows</b></summary>

1. Download [`Desinstalar-Craftify.exe`](https://github.com/jorgi7/CRAFTIFY/raw/main/windows/Desinstalar-Craftify.exe) and open it.
2. Check what will be removed, choose whether to delete your sign-in and settings, and click **Uninstall**.

Windows may show the same unknown publisher warning as when you installed it.

</details>

<details>
<summary><b>macOS</b> (Apple chip and Intel)</summary>

Open **Terminal** and paste. To **keep** your sign-in and settings:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/mac/desinstalar.sh | bash
```

To remove **everything**, including sign-in, key and settings:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/mac/desinstalar.sh | bash -s tudo
```

</details>

<details>
<summary><b>Linux</b></summary>

Open a terminal and paste. To **keep** your sign-in and settings:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/linux/desinstalar.sh | bash
```

To remove **everything**, including sign-in, key and settings:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/linux/desinstalar.sh | bash -s tudo
```

The system packages stay, because other programs may use them.

</details>

## Good to know

- The source code is not published here, only the finished app.
- The app opens in English. You can switch to Brazilian Portuguese in **Settings**.
- The core is Rust with [Tauri](https://tauri.app). The interface is plain HTML, CSS and JavaScript.

## Notice

This is a personal project. It is not made, endorsed or supported by Spotify. Spotify is a trademark of Spotify AB.

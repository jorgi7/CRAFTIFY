# CRAFTIFY

A light Spotify player built in Rust, for Windows, Mac and Linux.

> ⚠️ **It only works if you have Spotify Premium.** ⚠️

> 🧪 **All of Craftify is still in beta, on every system.** Found a bug? Message me on Discord: **@8ga6**

<h3 align="center">Choose your operating system</h3>
<p align="center">
<a href="https://github.com/jorgi7/CRAFTIFY/releases/latest/download/CRAFTIFY.zip"><img src="docs/os/windows.svg" width="200" alt="Download for Windows"></a>
<a href="#mac"><img src="docs/os/mac.svg" width="200" alt="Install on Mac"></a>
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

- Windows 11, a Mac (Apple chip or Intel) or a 64-bit Linux PC
- Spotify **Premium**
- A free Client ID from the [Spotify developer dashboard](https://developer.spotify.com/dashboard)

## Install

### Windows

1. Get `CRAFTIFY.zip` from the [latest release](https://github.com/jorgi7/CRAFTIFY/releases/latest).
2. Take `Craftify.exe` out of the zip and put it in a folder of yours.
3. Open it. Windows may warn about an unknown publisher, because the app has no paid signature. If you got it from this page, choose **More info** and then **Run anyway**.

### Mac

There are two versions. To see which chip you have, open the  menu > **About This Mac**.

| Your Mac | What to download |
| --- | --- |
| **Apple chip** (M1, M2, M3, M4, M5) | [`Craftify-mac.zip`](https://github.com/jorgi7/CRAFTIFY/releases/download/v0.4.0-beta.1/Craftify-mac.zip) |
| **Intel** | [`Craftify-mac-intel.tar.gz`](https://github.com/jorgi7/CRAFTIFY/releases/download/v0.4.0-beta.1/Craftify-mac-intel.tar.gz) |

**Apple chip** (macOS 13 or newer)

1. Open `Craftify-mac.zip` and drag **Craftify** to **Applications**.
2. Follow the [Mac tutorial](docs/TUTORIAL-MAC.md) or the [1-minute video, in Portuguese](https://github.com/jorgi7/CRAFTIFY/releases/download/v0.4.0-beta.1/tutorial-mac.mp4). It covers the Mac security warning and how to turn on the sound.

**Intel** (macOS 11 or newer)

The Spotify player used by the new version only exists for Apple chips. So on Intel, Craftify is version 0.3.0, which opens in a [Google Chrome](https://www.google.com/chrome/) window. It has search, playlists, lyrics, themes and the Spotify deck, but no equalizer, no desk for your own files, no mini player and no global shortcuts. With Chrome installed, open **Terminal** and paste:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/releases/download/v0.4.0-beta.1/Craftify-mac-intel.tar.gz | tar xz -C /Applications && open /Applications/Craftify.app
```

The Mac video and tutorial are for the Apple chip version. On Intel, just follow [how to sign in](#sign-in).

### Linux

For 64-bit Intel and AMD PCs. Install the packages it uses. On Arch:

```sh
sudo pacman -Syu --needed webkit2gtk-4.1 libpulse libayatana-appindicator
```

On Ubuntu or Debian:

```sh
sudo apt install libwebkit2gtk-4.1-0 pulseaudio-utils libayatana-appindicator3-1
```

Then Craftify itself, without `sudo`:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/releases/download/v0.4.0-beta.1/Craftify-linux.tar.gz | tar xz -C /tmp && /tmp/craftify --install
```

It shows up in your app menu. The rest is in the [Linux tutorial](docs/TUTORIAL-LINUX.md) and the [1-minute video, in Portuguese](https://github.com/jorgi7/CRAFTIFY/releases/download/v0.4.0-beta.1/tutorial-linux.mp4).

### What is different on Apple chip Macs and Linux

It is the same Craftify, as a real app, without Chrome: equalizer, full DJ desk, mini player, quick search, shortcuts and performance mode. Two things are different:

- The sound comes from **Soloist**, a player made by Spotify that Craftify downloads for you. The first time, you create a free key and connect from the Spotify app. After that, everything is picked on your computer.
- On Linux with **Wayland**, global shortcuts are created in your system settings, and the system decides where windows go.

The memory numbers above are for Windows.

## Updates

When a new version comes out, Craftify shows a message with what changed. Click **Update now** and it downloads the new version, checks its signature and opens again by itself. Version 0.1.0 does not have this yet, so download 0.2.0 by hand once.

To look for updates, Craftify asks this GitHub page when it opens and every 6 hours.

## Signing in

1. Open the dashboard above and create an app.
2. On the CRAFTIFY sign-in screen, open **Use my own Client ID** and follow the steps. It shows the exact address to paste into your Spotify app.
3. Copy the **Client ID**, paste it into CRAFTIFY and sign in on Spotify's own page.

This video shows every step (46 seconds, with sound):

https://github.com/user-attachments/assets/9d99444d-8ae7-4f43-80f9-f18ca3734b6a

If the video does not open here, as in the GitHub app, [download it](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/how-to-sign-in.mp4).

Never share your **Client Secret**. CRAFTIFY does not ask for it, and your password is only typed on Spotify's page.

## Good to know

- The source code is not published here, only the finished app.
- The app opens in English. You can switch to Brazilian Portuguese in **Settings**.
- The core is Rust with [Tauri](https://tauri.app). The interface is plain HTML, CSS and JavaScript.

## Notice

This is a personal project. It is not made, endorsed or supported by Spotify. Spotify is a trademark of Spotify AB.

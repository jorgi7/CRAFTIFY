# CRAFTIFY

A light Spotify player for Windows, built in Rust.

> ⚠️ **It only works if you have Spotify Premium.** ⚠️

**[Download for Windows](https://github.com/jorgi7/CRAFTIFY/releases/latest)** · [Leia em português](README.pt-BR.md)

![Home screen](docs/home.png)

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
| ![Synced lyrics](docs/lyrics.png) | ![Themes](docs/themes.png) |

![DJ desk with two decks](docs/dj.png)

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

- Windows 11 (the only version tested so far)
- Spotify **Premium**
- A free Client ID from the [Spotify developer dashboard](https://developer.spotify.com/dashboard)

## Install

1. Get `CRAFTIFY.zip` from the [latest release](https://github.com/jorgi7/CRAFTIFY/releases/latest).
2. Take `Craftify.exe` out of the zip and put it in a folder of yours.
3. Open it. Windows may warn about an unknown publisher, because the app has no paid signature. If you got it from this page, choose **More info** and then **Run anyway**.

## Signing in

1. Open the dashboard above and create an app.
2. On the CRAFTIFY sign-in screen, open **Use my own Client ID** and follow the steps. It shows the exact address to paste into your Spotify app.
3. Copy the **Client ID**, paste it into CRAFTIFY and sign in on Spotify's own page.

This video shows every step (46 seconds, with sound):

https://github.com/user-attachments/assets/57f5ff2b-f8a2-43d2-a2a6-bf63c8c1fc32

Never share your **Client Secret**. CRAFTIFY does not ask for it, and your password is only typed on Spotify's page.

## Good to know

- The source code is not published here, only the finished app.
- The app opens in English. You can switch to Brazilian Portuguese in **Settings**. The screenshots and the video still show it in Portuguese.
- The core is Rust with [Tauri](https://tauri.app). The interface is plain HTML, CSS and JavaScript.

## Notice

This is a personal project. It is not made, endorsed or supported by Spotify. Spotify is a trademark of Spotify AB.

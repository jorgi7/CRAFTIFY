# Craftify on Linux

Test version, for 64-bit Intel and AMD PCs. It is a real app with its own window.

## Before you start

- A Spotify **Premium** account.
- The Spotify app on your phone or another computer, on the **same Wi-Fi network**. It is only needed the first time.
- A system from 2022 or later (Arch, Ubuntu 22.04, Fedora 36 or newer), with PipeWire or PulseAudio.
- You don't need Chrome.

## 1. Install

If you used the version that opened in Chrome, close it first.

### 1. Install what it needs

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

`libpulse` (or `pulseaudio-utils`) makes the equalizer and the bars work. `libayatana-appindicator` is the tray icon; on GNOME it also needs the AppIndicator extension.

### 2. Install Craftify

Without `sudo`:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-linux.tar.gz | tar xz -C /tmp && /tmp/craftify --install
```

### 3. Turn on the bars and the equalizer

> [!IMPORTANT]
> In version 0.4.0, anyone on **PipeWire** (Arch, Fedora and recent Ubuntu) needs this step. Without it the music plays, but the bars don't move and the equalizer changes nothing.

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/linux/corrigir-som.sh | bash
```

Also without `sudo`, and it doesn't touch your system's sound. If Craftify was already open, quit it completely with `~/.local/bin/craftify --quit`. If you ever install Craftify again, repeat this step.

It shows up in your app menu as **Craftify**. `sudo` is only for the packages, Craftify doesn't need it.

## 2. Sign in

1. Open **Use my own Client ID**.
2. Open the [Spotify dashboard](https://developer.spotify.com/dashboard) and click **Create app**.
3. Give it a name and a description. Under **Redirect URI**, paste `http://127.0.0.1:8750/callback` and click **Add**.
4. If it asks which APIs you will use, check **Web API**. Accept the terms and save.
5. Copy the **Client ID**, paste it into Craftify and click **Sign in with Spotify**.

If you already use Craftify on another computer, you can use the same Client ID.

## 3. Turn on the sound

The sound comes from **Soloist**, a small player made by Spotify. Craftify shows a window for each step:

1. **Download from Spotify**: about 15 MB, straight from Spotify.
2. **Paste your key**: click **Open the page** (if it doesn't open, paste `https://developer.spotify.com/dashboard/soloist` into your browser), sign in, create the key, copy it, paste it into Craftify and click **Save**.
3. **Connect once from the Spotify app**: on your phone (or in the Spotify app on this same computer), play a song, open the device list and pick **Craftify (your PC name)**. The window closes by itself when it works.

Steps 2 and 3 are only for the first time. **After that you don't need the phone anymore**: search, playlists, queue, next and volume are all picked on your computer.

Spotify makes each version of the player last 90 days; when it expires, Craftify tells you and you click **Download the new version**.

> Your Soloist key and your Client Secret are yours alone. Don't send them to anyone, not even in a screenshot.

## 4. Closing and background play

Closing the window doesn't stop the music. To come back, open Craftify again from the menu or the tray icon. After 1 minute closed, it frees the window's memory.

To quit completely, right-click Craftify in the app menu and choose **Quit**, use the tray icon, or run:

```sh
~/.local/bin/craftify --quit
```

## If something goes wrong

- **It doesn't open:** run `~/.local/bin/craftify` in the terminal and send me what it prints. If it mentions `libwebkit2gtk-4.1`, the first package is missing.
- **Craftify isn't in Spotify's device list:** check that both are on the same network, turn off your VPN and make sure your firewall doesn't block the local network.
- **The bars don't move or the equalizer won't turn on:** run `pactl info`. If it fails, `libpulse` is missing; on PipeWire you also need `pipewire-pulse`. If it works, see [the equalizer fix](#equalizer-and-bars-not-working-pipewire).
- **"Craftify couldn't open", port 8750:** the old version is still open. Close it and try again.
- **The music went silent after a crash with the equalizer on:** open Craftify again; it puts the sound back on its normal path.
- **The key doesn't work:** in **Settings** > **Spotify's player**, click **Change the key**.

### Equalizer and bars not working (PipeWire)

If the music plays but the equalizer changes nothing and the bars don't move, it is a bug in version 0.4.0: on PipeWire it doesn't recognize its own music. This command fixes it, without `sudo` and without touching your system's sound:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/linux/corrigir-som.sh | bash
```

Then quit Craftify completely and open it from your app menu:

```sh
~/.local/bin/craftify --quit
```

To undo it, run the same command with `| bash -s desfazer` at the end. If you install Craftify again, run the fix again. What it does is in [`linux/corrigir-som.sh`](../linux/corrigir-som.sh).

### See-through or half-drawn window (NVIDIA)

If the Craftify window is see-through and only the part under the mouse shows up, it is a conflict with WebKitGTK 2.54 on NVIDIA cards. Quit Craftify completely and open it like this:

```sh
~/.local/bin/craftify --quit
env WEBKIT_DISABLE_DMABUF_RENDERER=0 WEBKIT_DMABUF_RENDERER_FORCE_SHM=1 ~/.local/bin/craftify
```

If the window is whole now, make it permanent in your app menu:

```sh
sed -i '/FORCE_SHM/!{s#^Exec="#Exec=env "#;s#^Exec=env #Exec=env WEBKIT_DISABLE_DMABUF_RENDERER=0 WEBKIT_DMABUF_RENDERER_FORCE_SHM=1 #}' ~/.local/share/applications/craftify.desktop
```

If you install Craftify again, you may need to repeat the last command.

## Uninstalling

To remove Craftify and **keep** your sign-in and settings:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/linux/desinstalar.sh | bash
```

To remove **everything**, including sign-in, key and settings:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/linux/desinstalar.sh | bash -s tudo
```

Your music and mixes stay. The packages from the first step stay too, because other programs may use them.

## What's inside

Everything the Windows version has:

- **Equalizer**, in **Settings**: presets, Pro mode, effects and one setting for each headphone or speaker.
- **Full DJ desk**: the Spotify deck and the **My files** tab, with two decks, mixing and recording of your own music.
- **Mini player**, **performance mode** (just a small bar on screen), animated lyrics and themes.
- **Shortcuts that work anywhere**, which you can change in **Settings** (some Linux desktops already use `Ctrl Alt` with the arrows):

| Shortcut | What it does |
| --- | --- |
| `Ctrl Alt B` | Quick search |
| `Ctrl Alt P` | Play or pause |
| `Ctrl Alt →` and `Ctrl Alt ←` | Next and previous |
| `Ctrl Alt ↑` and `Ctrl Alt ↓` | Volume |
| `Ctrl Alt L` | Like |
| `Ctrl Alt J` | Mini player |

On **Wayland**, the system doesn't let an app create global shortcuts, choose where its window goes or stay on top. For shortcuts, create a custom one in your system's keyboard settings with one of these commands:

```sh
sh -c "~/.local/bin/craftify --key toggle"
```

Replace `toggle` with `next`, `prev`, `up`, `down`, `like`, `mini` or `quick` (quick search). Automatic light mode in full screen is also X11 only.

For the desk to open `wma` and `opus` files, install `ffmpeg`. The other formats work without it.

## What to test

- [ ] It opened and signed in
- [ ] Sound came out
- [ ] The bars dance to the music
- [ ] Equalizer: it turned on, the sound changed and there were no gaps or echo
- [ ] Switched headphones or speakers with the equalizer on and the sound followed
- [ ] DJ desk: opened your own music, mixed and recorded
- [ ] Shortcuts, quick search, mini player and performance mode
- [ ] Closed with the X, the music kept going and moved to the next song by itself
- [ ] After about 2 minutes closed, it reopened showing the right song
- [ ] Smooth or choppy animations
- [ ] Memory in `htop` or your system monitor, with the window open and closed (add up `craftify`, `WebKit` and `soloist`)

All of Craftify is in beta. If something goes wrong, message me on Discord, **@8ga6**, with a screenshot, but **without the key showing**.

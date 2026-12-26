# Craftify on Mac

Test version, for Macs with an Apple chip (M1 to M5). It is a real app with its own window. If your Mac is **Intel**, use the [other version](https://github.com/jorgi7/CRAFTIFY#macos-with-intel).

## Before you start

- A Spotify **Premium** account.
- The Spotify app on your phone or another computer, on the **same Wi-Fi network**. It is only needed the first time.
- macOS 13 or newer. The equalizer and the bars need macOS 14.2 or newer.
- You don't need Chrome.

## 1. Install

1. If you used the version that opened in Chrome, close it first.
2. Double-click `Craftify-mac.zip` and drag **Craftify** to the **Applications** folder.
3. Open Craftify. Your Mac will say it couldn't verify the app, because it doesn't have Apple's paid signature. Close the message, don't move the app to the Trash.
4. Go to **System Settings** > **Privacy & Security**, scroll down to the security section and click **Open Anyway**. Your Mac asks for your password or Touch ID. Only do this if the file came from someone you trust.

This is only for the first time.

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
2. **Paste your key**: click **Open the page**, sign in, create the key, copy it, paste it into Craftify and click **Save**.
3. **Connect once from the Spotify app**: on your phone (or in the Spotify app on this same computer), play a song, open the device list and pick **Craftify (Mac)**. The window closes by itself when it works.

Steps 2 and 3 are only for the first time. **After that you don't need the phone anymore**: search, playlists, queue, next and volume are all picked on your computer.

Spotify makes each version of the player last 90 days; when it expires, Craftify tells you and you click **Download the new version**.

> Your Soloist key and your Client Secret are yours alone. Don't send them to anyone, not even in a screenshot.

## 4. Closing and background play

Closing the window doesn't stop the music. To come back, click Craftify in the Dock or its icon in the menu bar. After 1 minute closed, it frees the window's memory.

To quit completely, click the menu bar icon and choose **Quit**.

## Permissions your Mac asks for

- **Local network**: so the Spotify app can find Craftify in step 3. Allow it.
- **System audio recording**: for the equalizer and the bars. Craftify only listens to its own music and records nothing. If you say no, the music still plays, just without those two.

## If something goes wrong

- **Craftify isn't in Spotify's device list:** check that both are on the same network, turn off your VPN, and see if Craftify is on under **System Settings** > **Privacy & Security** > **Local Network**.
- **The bars don't move or the equalizer turns itself off:** in **Privacy & Security**, find the screen and system audio recording section and turn Craftify on. Then quit and open it again.
- **"Craftify couldn't open", port 8750:** the old version is still open. Close it and try again.
- **The key doesn't work:** in **Settings** > **Spotify's player**, click **Change the key**.

## Uninstalling

The commands to remove Craftify, keeping your sign-in and settings or not, are in [Uninstalling](../README.md#uninstalling).

## What's inside

Everything the Windows version has:

- **Equalizer**, in **Settings**: presets, Pro mode, effects and one setting for each headphone or speaker.
- **Full DJ desk**: the Spotify deck and the **My files** tab, with two decks, mixing and recording of your own music.
- **Mini player**, **performance mode** (just a small bar on screen), animated lyrics and themes.
- **Shortcuts that work anywhere**, which you can change in **Settings**:

| Shortcut | What it does |
| --- | --- |
| `⌃ ⌥ B` | Quick search |
| `⌃ ⌥ P` | Play or pause |
| `⌃ ⌥ →` and `⌃ ⌥ ←` | Next and previous |
| `⌃ ⌥ ↑` and `⌃ ⌥ ↓` | Volume |
| `⌃ ⌥ L` | Like |
| `⌃ ⌥ J` | Mini player |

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
- [ ] Memory in Activity Monitor, with the window open and closed

All of Craftify is in beta. If something goes wrong, message me on Discord, **@8ga6**, with a screenshot, but **without the key showing**.

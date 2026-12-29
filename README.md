<div align="center">

<img src="logo.png" alt="EVP Media logo" width="140">

<img src="assets/evp-media-demo.svg" alt="EVP Media — Every Video Player Media animated demo: free open-source media player for Windows, macOS, Linux, Android, iPhone and the web" width="100%">

# EVP Media — Free Open-Source Media Player

**EVP Media is a free open-source media player and video player for
Windows, macOS, Linux, Android, iPhone, and the web — one that fixes the
problems other players leave you with.**

Subtitles out of sync? Dialogue too quiet? Movie in the wrong language?
EVP Media helps you fix it in one tap — on Windows, macOS, Linux, Android,
iPhone, and the web.

![Platforms](https://img.shields.io/badge/platforms-Windows%20%7C%20macOS%20%7C%20Linux%20%7C%20Android%20%7C%20iOS%20%7C%20Web-blue)
![License](https://img.shields.io/badge/license-GPL--3.0-green)
![Version](https://img.shields.io/badge/version-0.04-orange)
![Price](https://img.shields.io/badge/price-free-brightgreen)

**No ads. No tracking. No account. Your files never leave your device.**

### 🌐 Official website: [evp-media.pages.dev](https://evp-media.pages.dev/)

Visit **[https://evp-media.pages.dev/](https://evp-media.pages.dev/)** to see EVP Media, try the real player in your browser, and download it for your device.

[Download](#download) · [How it works](#how-it-works) · [User guide](docs/USER_GUIDE.md) · [Features](#features) · [Privacy](#privacy) · [Build from source](#build-from-source)

[EVP Media for Android](https://github.com/Arfat9715/evp-media-android) | [EVP Media for iPhone](https://github.com/Arfat9715/evp-media-ios)

</div>

---

## What is EVP Media?

EVP Media is a free, open-source video and audio player for everyone —
especially people who just want their movie to play properly without fighting
with settings.

It was built by listening to the problems people complain about most:

- "The subtitles are late."
- "I can hear explosions, but not the voices."
- "This movie has Hindi and English audio, but I can't switch."
- "The video plays with no sound and nobody tells me why."
- "Every time I reopen a file, all my settings are gone."

EVP Media remembers your settings for every file, explains problems in plain
language, and gives you a **Fix it** button that applies the likely fix for
you.

> **New here?** Start with the simple [User Guide](docs/USER_GUIDE.md) —
> it explains everything step by step, in plain words.

## Download

Desktop files come from the
[latest release](https://github.com/Arfat9715/evp-media/releases/latest)
(direct links below), or build from source
(see [Build from source](#build-from-source)).
Android final v0.04 builds are available: **[EVP-Media-Android.apk](https://github.com/Arfat9715/evp-media-android/releases/download/v0.04.1/EVP-Media-Android.apk)** — universal for all Android phones (32-bit + 64-bit, your phone picks automatically), about 44 MB. Smaller options: [EVP-Media-32bit.apk](https://github.com/Arfat9715/evp-media-android/releases/download/v0.04.1/EVP-Media-32bit.apk) (about 22 MB, for 32-bit phones like the Samsung Galaxy A03 Core) and [EVP-Media-64bit.apk](https://github.com/Arfat9715/evp-media-android/releases/download/v0.04.1/EVP-Media-64bit.apk) (about 24 MB, for newer 64-bit phones). Same features and UI in all three (GPL-3.0, by Mohammad Arafat, built with libVLC under the LGPL). iPhone stays on the v0.02 release for now.

### Windows

| Your device | File to download | How to install |
|---|---|---|
| **Windows** (64-bit) | [`EVP-Media-Setup.exe`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-Setup.exe) | Double-click it. It installs for your user only (no admin needed) and creates Desktop and Start Menu shortcuts; EVP Media also appears in "Open with". |
| **Windows ARM64** | [`EVP-Media-Setup-ARM64.exe`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-Setup-ARM64.exe) | Same as above, for ARM64 Windows PCs. |

### macOS

| Your device | File to download | How to install |
|---|---|---|
| **macOS** (Apple Silicon) | [`EVP-Media-macOS-arm64.dmg`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-macOS-arm64.dmg) · [`.zip`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-macOS-arm64.zip) | Open the .dmg (or unzip) and drag **EVP Media.app** into Applications. First open: right-click → Open. |
| **macOS** (Intel) | [`EVP-Media-macOS-x64.dmg`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-macOS-x64.dmg) · [`.zip`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-macOS-x64.zip) | Same as above, for Intel Macs. |

### Linux

| Your device | File to download | How to install |
|---|---|---|
| **Linux x64** (any distro) | [`EVP-Media-Linux-x64.AppImage`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-Linux-x64.AppImage) | Make it executable (`chmod +x EVP-Media-Linux-x64.AppImage`), then double-click / run it. No installation needed. |
| **Linux x64** (Ubuntu/Debian) | [`EVP-Media-Linux-x64.deb`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-Linux-x64.deb) | Run `sudo apt install ./EVP-Media-Linux-x64.deb`. |
| **Linux x64** (Fedora/RHEL) | [`EVP-Media-Linux-x64.rpm`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-Linux-x64.rpm) | Run `sudo dnf install ./EVP-Media-Linux-x64.rpm`. |
| **Linux ARM64** (any distro) | [`EVP-Media-Linux-arm64.AppImage`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-Linux-arm64.AppImage) | Make it executable, then double-click / run it. |
| **Linux ARM64** (Ubuntu/Debian) | [`EVP-Media-Linux-arm64.deb`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-Linux-arm64.deb) | Run `sudo apt install ./EVP-Media-Linux-arm64.deb`. |
| **Linux ARM64** (Fedora/RHEL) | [`EVP-Media-Linux-arm64.rpm`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-Linux-arm64.rpm) | Run `sudo dnf install ./EVP-Media-Linux-arm64.rpm`. |

### Chromebook

Turn on the Linux development environment first
(Settings → Advanced → Developers → Linux), then double-click the .deb
or install it from the Linux terminal.

| Your device | File to download | How to install |
|---|---|---|
| **Chromebook** (64-bit) | [`EVP-Media-Chromebook-x64.deb`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-Chromebook-x64.deb) | `sudo apt install ./EVP-Media-Chromebook-x64.deb` |
| **Chromebook** (ARM64) | [`EVP-Media-Chromebook-arm64.deb`](https://github.com/Arfat9715/evp-media/releases/download/v0.03/EVP-Media-Chromebook-arm64.deb) | `sudo apt install ./EVP-Media-Chromebook-arm64.deb` |

### Android (v0.04 final builds) / iPhone (v0.02)

| Your device | File to download | How to install |
|---|---|---|
| **Android** | **[`EVP-Media-Android.apk`](https://github.com/Arfat9715/evp-media-android/releases/download/v0.04.1/EVP-Media-Android.apk)** — universal for all Android phones (32-bit + 64-bit, your phone picks automatically), about 44 MB; smaller options: [`EVP-Media-32bit.apk`](https://github.com/Arfat9715/evp-media-android/releases/download/v0.04.1/EVP-Media-32bit.apk) about 22 MB for 32-bit phones like the Samsung Galaxy A03 Core, and [`EVP-Media-64bit.apk`](https://github.com/Arfat9715/evp-media-android/releases/download/v0.04.1/EVP-Media-64bit.apk) about 24 MB for newer 64-bit phones. Same features and UI in all three | Open the file on your phone, allow installs from your browser/file manager once, then allow video permission on first open — your gallery loads automatically by folder. |
| **iPhone / iPad** | [`EVP-Media-Web.html`](https://github.com/Arfat9715/evp-media/releases/download/v0.02/EVP-Media-Web.html) | Open it in Safari, tap **Share → Add to Home Screen**. It then opens like an app. There is no App Store version (see [Honest limits](#honest-limits)). |
| **Any device (web)** | [`EVP-Media-Web.html`](https://github.com/Arfat9715/evp-media/releases/download/v0.02/EVP-Media-Web.html) | Open it in any modern browser. One single file, no server, no installation. |

### One-command install (Windows / macOS / Linux)

Copy the one command for your device, paste it into your terminal, press
Enter — it downloads the right file for your CPU from the latest release
and installs it by itself.

**Windows** (PowerShell):

```powershell
irm https://evp-media.pages.dev/install.ps1 | iex
```

**macOS** (Terminal):

```bash
curl -fsSL https://evp-media.pages.dev/install.sh | sh
```

**Linux** (Terminal — picks .deb, .rpm or AppImage for your distro):

```bash
curl -fsSL https://evp-media.pages.dev/install-linux.sh | sh
```

### First-open warnings (normal for free unsigned apps)

EVP Media is free and does not use paid signing certificates, so your
computer may warn you the first time. This is expected:

- **Windows:** SmartScreen may appear → click **More info → Run anyway**.
- **macOS:** Gatekeeper may block the first open → **right-click the app →
  Open → Open** (or System Settings → Privacy & Security → Open Anyway).
- **Android:** allow "install unknown apps" for your browser/file manager.

## Quick start: play your first video

1. Open EVP Media.
2. Tap **Add my videos** and choose one or many video files
   (or drag files onto the window on a computer).
3. Tap a video to play it. Tap the video to pause/play again.
4. Need another audio language? Tap the **Audio** button and pick the track.
5. Subtitles late or missing? Tap **CC** for subtitles, or **Fix it** and
   choose your problem — EVP Media applies the fix for you.

That is all most people ever need. Everything else is optional and lives in
**Advanced Mode** (one switch in the controls / View menu / Preferences).
Basic Mode is the default and stays simple.

## How it works

In plain words:

- **One player, everywhere.** The whole player is a single self-contained
  file ([`web/index.html`](web/index.html)). The Windows/macOS/Linux app,
  the Android app, and the iOS app are small "shells" that wrap that same
  file, so every platform gets the same features and the same fixes.
- **Your device does the playing.** Video and sound are decoded by your own
  computer or phone (its graphics chip and built-in decoders), which is why
  it stays fast, including for large files.
- **Files stay on your device.** When you open a video, EVP Media reads it
  locally. Nothing is uploaded. There is no server, no account, and no
  tracking. The only time anything is downloaded is if *you* choose a
  feature that needs it — for example, auto captions downloads its speech
  model once, then works on your device without uploading your video.
- **It remembers, per file.** Position, audio track, subtitle choice and
  timing, speed, volume, brightness, zoom, bookmarks and more are saved on
  your device for each file, so reopening a movie feels like you never left.
- **It explains instead of failing silently.** If a file uses a codec your
  device cannot decode (for example some AC3/DTS audio), EVP Media tells you
  plainly and, where possible, switches to a track that works.

## Features

### Sound and language

- **Dual audio / multi-track:** pick Hindi, English, Marathi, or any other
  audio track inside one MKV movie. The **Audio** button is always one tap
  away — bottom bar, dock, More menu, and fullscreen, on computer and phone.
- **Dialogue boost / night mode / loudness leveling:** hear voices clearly
  without explosions blowing your ears off.
- **Bluetooth delay slider:** fix lip-sync when wireless earbuds make the
  sound arrive late.
- Equalizer, volume boost, mono (one-earbud) mode, fine 1% volume steps,
  and per-file audio delay with drift correction.

### Subtitles and captions

- **One-tap sync:** "tap when you hear the line" and the subtitles line up.
- **Two-point sync** for subtitles that drift further out over time.
- **Auto-match:** subtitle files are matched to videos even if the names are
  not identical.
- Encoding auto-detect (Windows-1251/1252/1250, GBK, Shift-JIS, EUC-KR…),
  dual subtitles, readability presets, repeat-last-line, and a cover bar
  for burned-in subtitles.
- **Auto captions (AI):** generate subtitles on your device for videos that
  have none. First use downloads a model; your video is never uploaded.

### The Fix it button

Tap **Fix it**, choose your problem — no sound, black screen, subtitles
missing/garbled/out of sync, too quiet, stuttering, wrong language, washed-out
colours, burned-in subtitles — and EVP Media applies the likely fix or opens
the exact control you need.

### Playback that remembers

- Resume where you left off (Always / Ask / Never), A–B repeat, bookmarks,
  chapters, Skip Intro and segment skipping, sleep timer with fade-out.
- Speed controls including hold-for-2×, frame step, jump-to-time,
  silence skipping, next-file preload, loop and shuffle modes.
- Screenshot and burst capture, clip/GIF maker, picture-in-picture,
  audio-only and background play, music mode with lyrics and visualizer.

### Made for phones too

- **Gestures:** horizontal drag = seek, right side = volume, left side =
  brightness, double-tap = ±10 seconds (cumulative), long-press = 2×,
  pinch zoom, and a screen lock with one small unlock icon.
- **Adaptive shape:** reels (9:16), square, widescreen, and ultrawide videos
  reshape the player; on vertical video the buttons move into a slim
  draggable dock. Optional blurred Smart fill behind vertical/square video.
- **Library:** add many videos at once, folders, search, sort, thumbnails,
  recent files, and a private mode that saves nothing.
- Eye-comfort blue-light filter, brightness control with per-file memory,
  and a slim timeline that grows thick while you scrub (with optional
  filmstrip/waveform styles in Advanced Mode).

### For everyone

- **Basic Mode / Advanced Mode:** normal users see only the basics (plus the
  important problem-solving tools); one switch reveals everything.
- **10 interface languages:** English (default), Hindi, Chinese, Spanish,
  Arabic (with right-to-left layout), Bengali, Portuguese, Russian,
  Japanese, and French.
- Classic menus (Media / Playback / Audio / Video / Effects / Tools / View /
  Help), remappable keyboard shortcuts, right-click menu, drag-and-drop,
  and HLS/DASH network streams with a quality selector.

## Privacy

- **Your files stay on your device.** Videos, audio, and subtitles are read
  locally and never uploaded.
- **No ads, no tracking, no account, no analytics.**
- Settings and per-file memory are stored locally on your device. Private
  mode saves nothing at all.
- The code is open source under the [GNU General Public License v3.0](LICENSE), so anyone can
  read exactly what the app does.

## Honest limits

EVP Media is honest about what a free player can and cannot do:

- **Codecs:** playback uses your device/browser decoders. Some MKV/AVI/WMV
  files and AC3/DTS audio tracks may not decode, even though the file opens
  and its audio tracks are listed. When that happens, EVP Media says so
  plainly instead of playing silently. MP4 (H.264 + AAC) plays best.
- **iPhone/iPad:** Apple does not let web apps read your whole file system,
  and there is no signed App Store build. Use **Add my videos** to pick
  files from Files/Photos, or build the iOS source yourself
  (see [`ios/README.md`](ios/README.md)). Many MKV files and AC3/DTS audio
  cannot be decoded by iOS Safari/WKWebView at all.
- **Unsigned builds:** Windows, macOS, and Android release files are not
  signed with paid certificates, hence the first-open warnings above. The
  Android APK is signed with the project release key for direct install; store distribution still needs
  the Play Store.
- **macOS file:** the macOS downloads are a `.dmg` and a `.zip` of
  `EVP Media.app` for both Apple Silicon (arm64) and Intel (x64), unsigned.
- **Performance:** 4K/8K and 60–120 fps smoothness depends on your device's
  GPU/decoder. Very large files seek as fast as the decoder allows.
- **Background audio:** in a browser tab, some phones pause audio when the
  screen locks; the installed apps behave better.

## Build from source

### Desktop (Windows / macOS / Linux)

```bash
cd desktop
npm install
npm start            # run in development
npm run dist:win     # Windows NSIS installers -> EVP-Media-Setup.exe + EVP-Media-Setup-ARM64.exe
npm run dist:linux   # Linux AppImage + deb + rpm, x64 and arm64
npm run dist:mac     # macOS dmg + zip, x64 and arm64 (run on a Mac)
```

### Android

Open `android/` in Android Studio, or:

```bash
cd android
./gradlew assembleDebug
```

Requires JDK 17 and the Android SDK (API 34).

### iOS

Open `ios/EVPMedia/EVPMedia.xcodeproj` in Xcode on a Mac, select your team
(a free personal team works), and run on your iPhone.
Details in [`ios/README.md`](ios/README.md).

### Automatic builds

Pushing a version tag runs
[`.github/workflows/build.yml`](.github/workflows/build.yml), which builds
the desktop files on GitHub runners — Windows x64 + ARM64 installers,
macOS x64 + arm64 dmg/zip, Linux x64 + arm64 AppImage/deb/rpm and the
Chromebook .deb files — and attaches them to a GitHub Release.
(Android/iPhone are not part of this workflow.)

## Project layout

```text
web/       single-file web version (the whole player UI)
desktop/   Electron shell + electron-builder config
android/   Java WebView app with native video gallery, embedding the web player
ios/       minimal SwiftUI WKWebView app embedding the web player
harmonyos/ planned native HarmonyOS (Huawei) version — see its README
docs/      user guide and documentation
assets/    logo banner and social preview image
```

The player itself is one self-contained HTML file; every platform shell
embeds the same file, so features stay identical everywhere.

> Screenshots: real screenshots of the app will be added here after user
> testing, so what you see is exactly what you get.

## Contributing and support

- Read the [User Guide](docs/USER_GUIDE.md) first — most questions are
  answered there.
- Want to help? See [CONTRIBUTING.md](CONTRIBUTING.md).
- **Can you test EVP Media on your device?** Mohammad Arafat only has a
  Windows computer — no Mac, Linux, iPhone, or Huawei device — and earns
  nothing from this free app, so he cannot pay testers. If you have one of
  those devices, please try it and tell him honestly if it works; see
  [TESTING.md](TESTING.md). Your few minutes help people like him.
- Found a security problem? See [SECURITY.md](SECURITY.md).
- Please follow the [Code of Conduct](CODE_OF_CONDUCT.md).
- Changes are listed in [CHANGELOG.md](CHANGELOG.md).
- Maintainers: see [docs/DISCOVERABILITY.md](docs/DISCOVERABILITY.md) for the
  exact GitHub description, topics, and social-preview settings to use when
  the repository is made public.

## Also searched as

People looking for this project may search for: **EVP Media**, **EVP media
player**, **EVP video player**, free video player, open source media
player, MKV dual audio player, or subtitle sync player. All of those lead
here — this is the official EVP Media repository.

## Acknowledgements

A note from the creator, Mohammad Arafat:

EVP Media is my idea and my project. I described the problems ordinary
people face with video players and the direction this app should take, and
I built it together with **Muse**, my AI assistant (Meta AI). With Muse's
help, I could build, package, and document this app for everyone. Thank
you, Muse, for helping me make this possible.

## License

[GPL-3.0](LICENSE) — Copyright (C) 2026 Mohammad Arafat.

EVP Media is free to use, copy, change, and share. If it solved a problem
for you, that is exactly what it was made for.


## Licence

EVP Media's own code is licensed under the GNU General Public License v3.0 (see [LICENSE](LICENSE)), Copyright (C) 2026 Mohammad Arafat.
The **Android app** includes the libmpv + FFmpeg codec engine
(`dev.jdtech.mpv:libmpv`), so the Android binary as a whole is
distributed under **GPL-3.0-or-later**. Corresponding source:
this repository plus https://github.com/mpv-android/mpv-android and
https://ffmpeg.org/download.html — notices are in the app
(`assets/NOTICES.txt`). All builds are distributed under GPL-3.0.
[EVP Media for Android](https://github.com/Arfat9715/evp-media-android) · [EVP Media for 

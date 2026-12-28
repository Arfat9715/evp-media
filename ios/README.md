# EVP Media for iPhone

**Every Video Player Media** — a free, open-source video player by
Mohammad Arafat, made so nobody is left out.

Liquid Glass (iOS 26 style) SwiftUI interface on the **MobileVLCKit
(libVLC)** engine by VideoLAN: every format including MKV, dual-audio
track selection, embedded + external subtitles, gestures (swipe to
seek, side swipes for volume/brightness, double-tap to skip), lock,
rotate, continue watching, favorites, playlist.

## Building

This project uses [XcodeGen](https://github.com/yonaskolb/XcodeGen) and
CocoaPods (for MobileVLCKit):

```sh
brew install xcodegen
./scripts/generate-icons.sh   # app icon + logo from ../logo.png
xcodegen generate
pod install
open EVP.xcworkspace
```

Or push to GitHub — `../.github/workflows/ios.yml` builds on a free macOS
runner for both the iOS Simulator and a real iPhone (arm64, unsigned)
and uploads the `.app` bundles. The unsigned device build can be
sideloaded onto a real iPhone (e.g. AltStore / Sideloadly).

## Licence note

The playback engine is [MobileVLCKit](https://code.videolan.org/videolan/VLCKit)
(libVLC) by VideoLAN and the VLC authors, used unmodified under
**LGPL-2.1-or-later**. Its source code is available from VideoLAN at
https://code.videolan.org/videolan/VLCKit. EVP Media's own source code
is open source; the LGPL does not force it, but we keep it open anyway.
Credit is also shown in the app under Settings → About EVP Media.

Icons: [Phosphor Icons](https://phosphoricons.com) (Fill), MIT — see
`CREDITS.md` and `LICENSE-Phosphor.txt`.

Built with the help of Muse (পিপ).

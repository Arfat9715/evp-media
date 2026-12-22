# EVP Media - iOS

Minimal SwiftUI + WKWebView app embedding the player
(`EVPMedia/EVPMedia/index.html`, same file as `../../web/index.html`).
`Info.plist` includes `NSPhotoLibraryUsageDescription`, so iOS asks for
photo-library permission and the app can show/play all your videos; files
can also be picked from Files / iCloud Drive with the document picker.

## Build & install (no App Store needed)

Building requires a **Mac with Xcode** (free from the Mac App Store).
There is no way to compile/sign an iOS app on Windows/Linux, and Apple
does not allow installing unsigned apps downloaded from the internet.

1. Open `EVPMedia/EVPMedia.xcodeproj` in Xcode.
2. Select the **EVPMedia** target -> **Signing & Capabilities**.
3. Choose your **Team**. A free Apple ID works: Xcode -> Settings ->
   Accounts -> add your Apple ID; it appears as a "Personal Team".
   If the bundle identifier is taken, change
   `com.arafatquest.evpmedia` to something unique.
4. Connect your iPhone with a cable (or same Wi-Fi), select it as the
   run destination, press **Run** (Cmd+R).
5. On the iPhone, trust the developer profile if asked:
   Settings -> General -> VPN & Device Management.

**Free Apple ID limit:** the installed app stops working after **7 days**.
Just press Run again in Xcode to reinstall - your files/settings inside
the app may reset. A paid Apple Developer account ($99/year) extends this
to 1 year and enables TestFlight/App Store distribution.

**For other people:** because this is open source, anyone with a Mac can
download the source from GitHub and build/install it on their own iPhone
the same way. The App Store is not required for source users.

## Honest limits

- Playback uses WKWebView decoders: many **MKV** files and **AC3/DTS**
  audio tracks cannot be decoded on iOS. The player says so plainly.
  MP4 (H.264 + AAC) plays best.
- iOS has no "all files" permission for the whole file system; access is
  through Photos permission + the Files document picker.

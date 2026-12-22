# EVP Media — GitHub Discoverability Settings (Maintainer Note)

This note lists the exact GitHub settings to use so people can find
**EVP Media** when they search for it by name.

> **Important:** while the repository is **private**, it will not appear in
> GitHub search or Google search for anyone except the owner. These
> settings prepare everything so the project is discoverable **once the
> owner validates it and makes the repository public**. No setting can
> guarantee a top search ranking — clear names, description, topics, and a
> good README are what help.

## Repository name

```
evp-media
```

Keep this exact name. People searching "EVP Media" or "evp-media" on
GitHub match the repository name first.

## Repository description (About section)

Use this exact text in the repository's **About → Description**:

```
EVP Media — a free, open-source media player and video player for Windows, macOS, Linux, Android and iPhone/web. No ads, no tracking; your files stay on your device.
```

## Topics (About → Topics)

Add these topics, one by one:

```
media-player
video-player
evp-media
open-source
mkv
dual-audio
subtitles
electron
android
ios
windows
macos
linux
```

Topics help GitHub show the repository when people browse or search for
"media player", "video player", "mkv", or "dual audio".

## Social preview image

In **Settings → General → Social preview**, upload:

```
assets/social-preview.png
```

(1280×640, already in this repository.) This is the image shown when the
repository link is shared on Facebook, X, WhatsApp, or anywhere else.

## Release asset names

Keep these exact file names in every GitHub Release, so download links and
searches stay consistent:

| Platform | Release file |
|---|---|
| Windows installer | `EVP-Media-Setup.exe` |
| macOS app (zip) | `EVP-Media-macOS.zip` |
| Linux AppImage | `EVP-Media-Linux.AppImage` |
| Linux Debian/Ubuntu package | `EVP-Media-Linux.deb` |
| Android app | `EVP-Media-Android.apk` |
| iPhone / web single file | `EVP-Media-Web.html` |
| Source package | `EVP-Media-github.zip` |

Suggested release title: **EVP Media v1.0.0 — Free Open-Source Media Player**

## Checklist for the day the repository goes public

1. Owner validates the app and gives the go-ahead.
2. Settings → General → Danger Zone → **Change visibility → Public**.
3. Set the description and topics above (About section, gear icon).
4. Upload `assets/social-preview.png` as the social preview.
5. Publish the release with the exact asset names above (not as a draft).
6. Add real screenshots of the app to the README.
7. Share the repository link from the Arafat Quest channel/website so
   search engines find it faster.

After going public, GitHub and Google usually need some days to index a
new repository. Searching the exact name **"EVP Media"** or **"evp-media
github"** is the fastest way to confirm it appears.

# Changelog

All notable changes to EVP Media are documented here.
The format is based on [Keep a Changelog](https://keepachangelog.com/),
and this project uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Planned

- Real app screenshots in the README after user testing.
- GitHub social preview image upload (`assets/social-preview.png`).

## [0.02] — 2026-12-23

### Added
- Android: real libmpv + FFmpeg codec engine (51 MB universal APK) —
  MKV, MOV, AVI, WMV, FLV, TS/M2TS, RM/RMVB, VOB, MXF and more play
  natively, with dual-audio and subtitle track switching, speed and
  200% volume booster in a clean glass player.
- Mobile Style 1 design (Android + iPhone/web): frosted-glass capsule
  controls, folder gallery, first-run welcome guide that asks video
  permission once — no popups after that, no audio-track popup at
  video start.
- Volume booster fixed to a real 200% on every platform.
- Official website: https://evp-media.pages.dev/

### Licence
- Android binary is GPL-3.0-or-later (libmpv/FFmpeg); other builds MIT.

## [0.01]

> This version is prepared but **not yet published**. It will be released
> only after the maintainer's validation.

### Added

- First complete EVP Media player for Windows, macOS, Linux, Android,
  iPhone/web, and any modern browser.
- Dual-audio / multi-track switching (for example Hindi/English in one MKV)
  with the Audio button always one tap away, including fullscreen and
  mobile docks.
- Fix it button: choose your problem (no sound, black screen, subtitle
  issues, too quiet, stuttering, wrong language, washed-out colours) and
  the player applies the likely fix or opens the exact control.
- Subtitle tools: auto-match, one-tap sync, two-point drift sync, encoding
  auto-detect, dual subtitles, readability presets, repeat last line,
  burned-in subtitle cover bar, and on-device auto captions (AI).
- Dialogue boost / night mode, loudness leveling, equalizer, volume boost,
  Bluetooth delay slider, mono mode, and per-file audio/subtitle delay.
- Per-file memory: position, audio track, subtitles, speed, volume,
  brightness, zoom/crop, bookmarks, chapters, and skip ranges.
- Basic Mode (default) and Advanced Mode with one switch.
- Mobile gestures, adaptive shape for reels/square/widescreen/ultrawide,
  draggable dock, screen lock, library with folders/search/thumbnails, and
  private mode.
- 10 interface languages, classic menus, remappable shortcuts, HLS/DASH
  streams, screenshot/burst capture, sleep timer, and music mode.
- Privacy by design: files stay on the device, no ads, no tracking, no
  account.
- Release files prepared: `EVP-Media-Setup.exe` (Windows),
  `EVP-Media-macOS.zip` (macOS app zip, Apple Silicon),
  `EVP-Media-Linux.AppImage`, `EVP-Media-Linux.deb`,
  `EVP-Media-Android.apk`, and `EVP-Media-Web.html` (iPhone/web).

# EVP Media User Guide — Free Media Player & Video Player

Welcome! This guide explains the EVP Media media player in simple words. You do not need any
technical knowledge. If you can tap a button, you can use EVP Media.

## 1. What is EVP Media?

EVP Media is a free app for watching videos and listening to audio on your
computer or phone. It works on Windows, macOS, Linux, Android, iPhone, and
in a web browser.

It was made to solve the problems people have most often:

- subtitles that come too early or too late,
- movie voices that are too quiet,
- movies with two languages (for example Hindi and English) where you
  cannot switch,
- videos that play with no sound and no explanation,
- settings that are forgotten every time you reopen a file.

There are **no ads, no tracking, and no account**. Your files stay on your
own device. Nothing is uploaded anywhere.

## 2. Install EVP Media

Download the file for your device from the Releases page:

- **Windows — `EVP-Media-Setup.exe`**
  Double-click the file and follow the installer. It installs for your user
  only, so no admin password is needed. You will get an EVP Media icon on
  your Desktop and in the Start Menu.
  If Windows shows a blue warning (SmartScreen), click
  **More info → Run anyway**. This happens because the app is free and
  unsigned, not because it is unsafe.

- **macOS — `EVP-Media-macOS.zip`** (Apple Silicon Macs)
  Unzip the file, then drag **EVP Media.app** into your Applications folder.
  The first time, right-click the app and choose **Open**, then **Open**
  again. macOS shows this warning for unsigned apps.

- **Linux — `EVP-Media-Linux.AppImage` or `EVP-Media-Linux.deb`**
  AppImage: right-click → Properties → allow executing, then double-click.
  Or in a terminal: `chmod +x EVP-Media-Linux.AppImage` and run it.
  Ubuntu/Debian: `sudo apt install ./EVP-Media-Linux.deb`.

- **Android — `EVP-Media-Android.apk`**
  Open the file on your phone. Android will ask permission to install apps
  from your browser or file manager — allow it, then tap Install.

- **iPhone / iPad — `EVP-Media-Web.html`**
  Open the file in Safari, tap the **Share** button, then
  **Add to Home Screen**. EVP Media will appear on your home screen and
  open like an app. (Apple does not allow a free App Store version, so this
  is the iPhone way for now.)

- **Any device — `EVP-Media-Web.html`**
  Just open the file in a modern browser. No installation at all.

## 3. Play your first video

1. Open EVP Media. You will see the **Library** with a big
   **Add my videos** button.
2. Tap it and choose your video files. You can choose many at once.
   On a computer you can also drag files onto the window.
3. Tap a video in the list. It starts playing, and the list hides itself so
   the video gets the whole screen.
4. Tap/click the video to pause, tap again to play.
5. Drag on the timeline (the thin bar at the bottom) to jump forward or
   backward. It grows thicker while you drag, so it is easy to use.

EVP Media remembers where you stopped. Close the app, come back tomorrow,
open the same movie — it continues from the same place.

## 4. Change the audio language (dual audio)

Many movies contain two or more soundtracks in one file — for example Hindi
and English. EVP Media lets you switch:

1. While the video plays, tap the **Audio** button
   (bottom bar on phones; also in the Audio menu on computers).
2. You will see every audio track in the file, with its language.
3. Tap the language you want. The sound changes immediately, and the video
   keeps playing from the same place.

EVP Media remembers your choice for that file. If a track uses a sound type
your device cannot play (for example AC3 or DTS on some devices), EVP Media
warns you before you switch, and can fall back to a track that works.

## 5. Subtitles

- Tap **CC** to turn subtitles on or off.
- EVP Media automatically matches subtitle files to your videos, even if
  the file names are not exactly the same.
- **Subtitles late or early?** Use one-tap sync: when you hear a line of
  dialogue, tap the sync button — the subtitles line up with the voices.
- **Subtitles drift more over time?** Use two-point sync: mark one line near
  the start and one near the end, and EVP Media stretches the timing to fit.
- **No subtitles at all?** In Advanced Mode, **Auto captions** can create
  subtitles on your device. The first time it downloads a small speech
  model; after that it works offline, and your video is never uploaded.
- You can change subtitle size, colour, position, and timing in the
  subtitle settings. Press **R** to hear the last line again.

## 6. The Fix it button

When something is wrong, you do not need to hunt through settings.

1. Tap **Fix it**.
2. Choose your problem: no sound, black screen, subtitles missing or
   garbled, subtitles out of sync, too quiet, stuttering, wrong language,
   washed-out colours, and more.
3. EVP Media applies the likely fix, or opens the exact control you need.

## 7. Sound helpers

- **Dialogue boost / night mode:** makes voices louder and explosions
  softer — perfect for watching at night.
- **Too quiet overall?** Volume boost and loudness leveling even things out.
- **Bluetooth earbuds sound late?** Move the Bluetooth delay slider until
  lips and voices match. EVP Media remembers it.
- **One earbud only?** Mono mode sends all sound to one side.

## 8. Phone gestures

- Drag left/right on the video: jump backward/forward (time is shown).
- Drag up/down on the **right** side: volume.
- Drag up/down on the **left** side: brightness.
- Double-tap left/right: back/forward 10 seconds (tap again to add more).
- Press and hold: play at 2× speed while you hold.
- Pinch with two fingers: zoom.
- Lock icon: locks the screen so touches do nothing; hold the small unlock
  icon to unlock.

Vertical videos (reels) and square videos reshape the player automatically,
and the buttons move into a small dock you can drag to any edge.

## 9. Basic Mode and Advanced Mode

EVP Media starts in **Basic Mode**: only the important buttons, nothing
confusing. The problem-solving tools (Fix it, Audio, subtitles, dialogue
boost, speed) are always visible.

When you want everything — equalizer, bookmarks, A–B repeat, sleep timer,
screenshot tools, stream quality, shortcut remapping, and much more — turn
on **Advanced Mode** (in the controls, View menu, or Preferences). One
switch, and nothing is ever removed; Advanced only reveals more.

## 10. How EVP Media works (in plain words)

- The whole player is **one single file**. The Windows, macOS, Linux,
  Android, and iOS apps are small shells wrapped around that same file, so
  every device gets the same player and the same fixes.
- **Your device plays the video** using its own graphics chip and decoders,
  which is why it is fast even with big files.
- **Your files never leave your device.** EVP Media reads them locally.
  There is no server, no account, and no tracking.
- **Settings are remembered per file** on your device: position, audio
  language, subtitle timing, speed, volume, brightness, and more.
- If your device cannot decode a file's sound or video type, EVP Media
  **tells you plainly** instead of failing silently.

## 11. Frequently asked questions

**Is EVP Media really free?**
Yes. It is open source under the MIT License. No ads, no paid version.

**Does it upload my videos?**
No. Files are read and played on your device only.

**Why does Windows/macOS warn me when I install?**
Because the app is not signed with a paid certificate. Use
**More info → Run anyway** (Windows) or **right-click → Open** (macOS).

**The video plays but there is no sound. Why?**
The audio track probably uses a codec your device cannot decode (often AC3
or DTS). Tap **Audio** and choose another track, or tap **Fix it → No
sound**. EVP Media will explain and switch where possible.

**Can I watch MKV files on iPhone?**
Sometimes. Apple's browser cannot decode many MKV files or AC3/DTS audio.
MP4 files (H.264 + AAC) work best on iPhone. EVP Media tells you honestly
when a file cannot play.

**How do I change the app language?**
Open Preferences and pick from 10 languages: English, Hindi, Chinese,
Spanish, Arabic, Bengali, Portuguese, Russian, Japanese, and French.

**I closed the movie halfway. Will it remember?**
Yes. Reopen the same file and it continues where you left off, with your
audio language, subtitles, and settings restored.

**Can I use it without installing?**
Yes — open `EVP-Media-Web.html` in any modern browser.

## 12. Honest limits

- Some files use codecs your device cannot decode (certain MKV/AVI/WMV
  files, AC3/DTS audio). EVP Media explains this instead of hiding it.
- iPhone has no App Store version and cannot read your whole file system;
  you pick files with **Add my videos**.
- The macOS download is a zip of the app for Apple Silicon, not a `.dmg`.
- 4K/8K smoothness depends on your device's graphics power.
- In a browser tab, some phones pause audio when the screen locks; the
  installed apps behave better.

---

Still stuck? Open **Fix it** inside the app first — it solves most
problems. For anything else, see the project README and issue tracker.

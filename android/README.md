# EVP Media - Android

Minimal Kotlin WebView app embedding the player (`app/src/main/assets/index.html`,
same file as `../web/index.html`). File picking uses the system document
picker (no broad storage permission needed); media permissions are declared
for library listing where granted.

Build (JDK 17 + Android SDK 34):

```bash
./gradlew assembleDebug
# APK: app/build/outputs/apk/debug/app-debug.apk
```

Or open this folder in Android Studio and press Run.

Note: playback uses the device WebView decoders; some MKV/AC3/DTS files may
not decode. The player explains this in plain language instead of failing
silently.

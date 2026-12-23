# Install EVP Media from the terminal (v0.02)

Website: https://evp-media.pages.dev/ · Releases: https://github.com/Arfat9715/evp-media/releases/tag/v0.02

## Windows
```powershell
winget install ArafatQuest.EVPMedia   # after winget-pkgs PR is merged; manifests in packaging/winget/
scoop bucket add evp https://github.com/Arfat9715/evp-media
scoop install evp-media               # manifest in packaging/scoop/
```
Direct: download EVP-Media-Setup.exe from the release and run it.

## macOS
```bash
brew tap Arfat9715/evp-media https://github.com/Arfat9715/evp-media
brew install --cask evp-media         # cask in packaging/homebrew/
```
Or download EVP-Media-macOS.dmg / .zip, drag EVP Media to Applications.
Unsigned: first launch right-click → Open.

## Linux
```bash
# Debian/Ubuntu
curl -LO https://github.com/Arfat9715/evp-media/releases/download/v0.02/EVP-Media-Linux.deb
sudo apt install ./EVP-Media-Linux.deb
# Fedora/RHEL
curl -LO https://github.com/Arfat9715/evp-media/releases/download/v0.02/EVP-Media-Linux.rpm
sudo dnf install ./EVP-Media-Linux.rpm
# Any distro (AppImage)
curl -LO https://github.com/Arfat9715/evp-media/releases/download/v0.02/EVP-Media-Linux.AppImage
chmod +x EVP-Media-Linux.AppImage && ./EVP-Media-Linux.AppImage
```

## Android
Download EVP-Media-Android.apk (51 MB, libmpv engine) and install.

## iPhone
- Easy: open EVP-Media-iPhone.html, Share → Add to Home Screen.
- Native unsigned IPA: EVP-Media-iPhone-unsigned.ipa is built by GitHub
  Actions (`.github/workflows/build-ios-ipa.yml`). iOS will NOT install an
  unsigned IPA directly — use AltStore/SideStore, which signs it with your
  own free Apple ID (refresh every 7 days), or add the AltStore source:
  https://raw.githubusercontent.com/Arfat9715/evp-media/main/altstore-source.json

## Verify downloads
`sha256sum -c SHA256SUMS-v0.02.txt`

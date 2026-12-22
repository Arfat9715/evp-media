# EVP Media - Desktop (Electron)

```bash
npm install
npm start          # run
npm run dist:win   # Windows NSIS installer (Desktop + Start Menu shortcuts)
npm run dist:linux # Linux AppImage + deb
npm run dist:mac   # macOS dmg (run on a Mac)
```

`index.html` is the whole player (same file as `../web/index.html`).
Builds are unsigned: Windows SmartScreen (More info -> Run anyway) and
macOS Gatekeeper (right-click -> Open) may warn on first launch.

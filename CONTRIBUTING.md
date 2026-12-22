# Contributing to EVP Media

Thank you for wanting to help! EVP Media exists to solve real problems for
real people, so every contribution — code, testing, translation, or a clear
bug report — matters.

## Before you start

- Read the [User Guide](docs/USER_GUIDE.md) so you know how the player is
  meant to feel: simple first, powerful when asked.
- Check existing issues before opening a new one.
- Be kind. We follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## Ways to contribute

- **Report a bug** using the bug report template. Include your device,
  platform, file type (for example MKV with AAC audio), and what happened.
  Never upload private videos; a short description is enough.
- **Suggest a feature** using the feature request template. Tell us the
  problem it solves — that is how EVP Media decides what to build.
- **Test on your device**, especially iPhone, Android phones, and large
  files, and report what you find.
- **Improve translations** for the 10 interface languages.
- **Write code** (see below).

## How the project is built

The whole player is one self-contained file, `web/index.html`. The desktop
(Electron), Android (Kotlin WebView), and iOS (SwiftUI WKWebView) apps are
small shells embedding that same file. The copies at `desktop/index.html`,
`android/app/src/main/assets/index.html`, and
`ios/EVPMedia/EVPMedia/index.html` must stay identical to `web/index.html`.

## Making a change

1. Fork the repository and create a branch from `main`.
2. Make your change in `web/index.html` (and copy it to the three embedded
   locations), or in the relevant shell.
3. Keep Basic Mode simple. New power features belong in Advanced Mode unless
   they solve an everyday problem.
4. Test on desktop and, if you can, on a phone-sized screen. Check pause/
   resume, audio-track switching, subtitles, and the Fix it button.
5. Do not add ads, tracking, accounts, or anything that uploads user files.
   Privacy is a core feature.
6. Open a pull request using the template and describe the problem your
   change solves.

## Building locally

See "Build from source" in the [README](README.md).

## License

By contributing, you agree that your contribution is licensed under the
[MIT License](LICENSE).

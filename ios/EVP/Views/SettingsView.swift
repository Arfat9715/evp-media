import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var store: LibraryStore
    @AppStorage("evp.rememberPosition") private var rememberPosition = true
    @AppStorage("evp.seekStep") private var seekStep = 10.0
    @AppStorage("evp.subtitlesDefaultOn") private var subtitlesDefaultOn = true
    @AppStorage("evp.subtitleSize") private var subtitleSize = 20.0
    @AppStorage("evp.preferredAudioLanguage") private var preferredAudioLanguage = ""
    @AppStorage("evp.gesturesEnabled") private var gesturesEnabled = true
    @State private var confirmClearImported = false
    @State private var confirmClearProgress = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                header
                group {
                    row(icon: "play", tint: EVPTheme.orange, title: "Playback",
                        subtitle: "Resume, skip step") { playbackDetail }
                    row(icon: "subtitles", tint: .purple, title: "Subtitles",
                        subtitle: subtitlesDefaultOn ? "On by default" : "Off by default") { subtitleDetail }
                    row(icon: "waveform", tint: .blue, title: "Audio",
                        subtitle: preferredAudioLanguage.isEmpty ? "Original track" : "Prefer \(preferredAudioLanguage.uppercased())") { audioDetail }
                    row(icon: "hand", tint: .teal, title: "Gestures",
                        subtitle: gesturesEnabled ? "Swipe seek, volume, brightness" : "Off") { gestureDetail }
                }
                group {
                    row(icon: "palette", tint: .pink, title: "Appearance",
                        subtitle: "Liquid Glass · Dark") { appearanceDetail }
                    row(icon: "translate", tint: .green, title: "Language",
                        subtitle: "English") { languageDetail }
                    row(icon: "hard-drives", tint: .gray, title: "Downloads & Storage",
                        subtitle: storageText) { storageDetail }
                }
                group {
                    row(icon: "info", tint: EVPTheme.orange, title: "About EVP Media",
                        subtitle: "Version 1.0 · Open source") { aboutDetail }
                }
                Text("Playback engine: MobileVLCKit / libVLC by VideoLAN (LGPL-2.1-or-later). Icons: Phosphor (MIT).")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.45))
                    .padding(.horizontal, 6)
            }
            .padding(.horizontal, 18)
            .padding(.bottom, 110)
        }
    }

    private var header: some View {
        HStack(spacing: 14) {
            Image("BucketLogo").resizable().scaledToFit().frame(width: 56, height: 56)
            VStack(alignment: .leading, spacing: 2) {
                Text("Settings").font(.largeTitle.bold()).foregroundStyle(.white)
                Text("EVP Media · Every Video Player Media")
                    .font(.subheadline).foregroundStyle(.white.opacity(0.6))
            }
            Spacer()
        }
        .padding(.top, 8)
    }

    private var storageText: String {
        let bytes = store.importedBytes()
        let mb = Double(bytes) / 1_048_576
        return mb < 0.1 ? "No imported files" : String(format: "Imported: %.1f MB", mb)
    }

    private func group<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        VStack(spacing: 0) { content() }
            .padding(.vertical, 6)
            .liquidGlass(cornerRadius: 26)
    }

    private func row<Destination: View>(icon: String, tint: Color, title: String,
                                        subtitle: String,
                                        @ViewBuilder destination: () -> Destination) -> some View {
        NavigationLink {
            detailPage(title: title) { destination() }
        } label: {
            HStack(spacing: 14) {
                PhIcon(name: icon, size: 21)
                    .foregroundStyle(.white)
                    .frame(width: 40, height: 40)
                    .background(tint.gradient, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                VStack(alignment: .leading, spacing: 2) {
                    Text(title).font(.body).foregroundStyle(.white)
                    Text(subtitle).font(.caption).foregroundStyle(.white.opacity(0.55))
                }
                Spacer()
                PhIcon(name: "caret-left", size: 16)
                    .foregroundStyle(.white.opacity(0.4))
                    .rotationEffect(.degrees(180))
            }
            .padding(.horizontal, 16).padding(.vertical, 11)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private func detailPage<Content: View>(title: String,
                                           @ViewBuilder content: () -> Content) -> some View {
        ZStack {
            EVPTheme.background.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 16) { content() }
                    .padding(18)
            }
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }

    private func toggleRow(_ title: String, _ subtitle: String, _ value: Binding<Bool>) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(title).foregroundStyle(.white)
                Text(subtitle).font(.caption).foregroundStyle(.white.opacity(0.55))
            }
            Spacer()
            Toggle("", isOn: value).labelsHidden().tint(EVPTheme.orange)
        }
        .padding(16)
        .liquidGlass(cornerRadius: 20)
    }

    // MARK: - Detail pages (every control is wired to real behaviour)

    private var playbackDetail: some View {
        VStack(spacing: 14) {
            toggleRow("Remember Position", "Resume videos where you left off", $rememberPosition)
            VStack(alignment: .leading, spacing: 10) {
                Text("Skip Step").foregroundStyle(.white).bold()
                Picker("Skip Step", selection: $seekStep) {
                    ForEach([5.0, 10.0, 15.0, 30.0], id: \.self) { value in
                        Text("\(Int(value))s").tag(value)
                    }
                }
                .pickerStyle(.segmented)
            }
            .padding(16)
            .liquidGlass(cornerRadius: 20)
        }
    }

    private var subtitleDetail: some View {
        VStack(spacing: 14) {
            toggleRow("Subtitles On by Default",
                      "Automatically select the first subtitle track", $subtitlesDefaultOn)
            VStack(alignment: .leading, spacing: 10) {
                Text("Subtitle Size · \(Int(subtitleSize))").foregroundStyle(.white).bold()
                Slider(value: $subtitleSize, in: 14...32, step: 1).tint(EVPTheme.orange)
                Text("Applies the next time a video starts.")
                    .font(.caption).foregroundStyle(.white.opacity(0.55))
            }
            .padding(16)
            .liquidGlass(cornerRadius: 20)
        }
    }

    private var audioDetail: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Preferred Audio Language").foregroundStyle(.white).bold()
            Text("When a video has several audio tracks, EVP picks this language automatically. Use a code like en, bn, hi — or leave empty for the original track.")
                .font(.subheadline).foregroundStyle(.white.opacity(0.65))
            TextField("e.g. en", text: $preferredAudioLanguage)
                .foregroundStyle(.white)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .padding(14)
                .liquidGlass(cornerRadius: 16)
        }
        .padding(16)
        .liquidGlass(cornerRadius: 20)
    }

    private var gestureDetail: some View {
        VStack(spacing: 14) {
            toggleRow("Player Gestures",
                      "Swipe left/right to seek · left side up/down for brightness · right side for volume · double-tap sides to skip",
                      $gesturesEnabled)
        }
    }

    private var appearanceDetail: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 14) {
                Image("BucketLogo").resizable().scaledToFit().frame(width: 48, height: 48)
                VStack(alignment: .leading) {
                    Text("Liquid Glass · Dark").foregroundStyle(.white).bold()
                    Text("Floating glass controls with orange accents, matching iOS 26.")
                        .font(.caption).foregroundStyle(.white.opacity(0.6))
                }
            }
        }
        .padding(16)
        .liquidGlass(cornerRadius: 20)
    }

    private var languageDetail: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("English").foregroundStyle(.white)
                Spacer()
                PhIcon(name: "check", size: 20).foregroundStyle(EVPTheme.orangeLight)
            }
            Text("More interface languages will be added by the community. EVP Media is open source — translations are welcome.")
                .font(.caption).foregroundStyle(.white.opacity(0.6))
        }
        .padding(16)
        .liquidGlass(cornerRadius: 20)
    }

    private var storageDetail: some View {
        VStack(spacing: 14) {
            HStack {
                Text("Imported Videos").foregroundStyle(.white)
                Spacer()
                Text(storageText).foregroundStyle(.white.opacity(0.65))
            }
            .padding(16)
            .liquidGlass(cornerRadius: 20)
            Button(role: .destructive) { confirmClearImported = true } label: {
                Text("Delete Imported Videos").frame(maxWidth: .infinity)
            }
            .padding(16)
            .liquidGlass(cornerRadius: 20)
            Button(role: .destructive) { confirmClearProgress = true } label: {
                Text("Clear Watch History").frame(maxWidth: .infinity)
            }
            .padding(16)
            .liquidGlass(cornerRadius: 20)
        }
        .confirmationDialog("Delete all imported videos?", isPresented: $confirmClearImported) {
            Button("Delete", role: .destructive) { Task { await store.clearImported() } }
            Button("Cancel", role: .cancel) {}
        }
        .confirmationDialog("Clear watch history?", isPresented: $confirmClearProgress) {
            Button("Clear", role: .destructive) { store.clearProgress() }
            Button("Cancel", role: .cancel) {}
        }
    }

    private var aboutDetail: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 14) {
                Image("BucketLogo").resizable().scaledToFit().frame(width: 56, height: 56)
                VStack(alignment: .leading) {
                    Text("EVP Media").font(.title3.bold()).foregroundStyle(.white)
                    Text("Every Video Player Media · Version 1.0")
                        .font(.caption).foregroundStyle(.white.opacity(0.6))
                }
            }
            Text("A free, open-source video player by Mohammad Arafat — made so nobody is left out, on every device.")
                .foregroundStyle(.white.opacity(0.8))
            Divider().overlay(.white.opacity(0.2))
            Text("Credits & Licences").font(.headline).foregroundStyle(.white)
            Text("• Playback engine: MobileVLCKit (libVLC) by VideoLAN and the VLC authors — LGPL-2.1-or-later. Source: code.videolan.org/videolan/VLCKit\n• Icons: Phosphor Icons — MIT.\n• Built with the help of Muse (পিপ).")
                .font(.subheadline).foregroundStyle(.white.opacity(0.75))
        }
        .padding(16)
        .liquidGlass(cornerRadius: 20)
    }
}

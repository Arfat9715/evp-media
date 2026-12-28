import SwiftUI
import UIKit

struct PlayerView: View {
    let item: VideoItem
    let url: URL
    @EnvironmentObject var store: LibraryStore
    @Environment(\.dismiss) private var dismiss
    @StateObject private var controller: PlayerController

    @State private var controlsVisible = true
    @State private var locked = false
    @State private var isLandscape = false
    @State private var showAudio = false
    @State private var showSubtitles = false
    @State private var showSpeed = false
    @State private var showInfo = false
    @State private var toast: String?
    @State private var gestureLabel: String?
    @State private var hideTask: Task<Void, Never>?

    @AppStorage("evp.seekStep") private var seekStep = 10.0
    @AppStorage("evp.gesturesEnabled") private var gesturesEnabled = true
    @AppStorage("evp.rememberPosition") private var rememberPosition = true

    init(item: VideoItem, url: URL, resumeAt: TimeInterval) {
        self.item = item
        self.url = url
        _controller = StateObject(wrappedValue: PlayerController(url: url, resumeAt: resumeAt))
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VLCPlayerSurface(controller: controller)
                .ignoresSafeArea()
            gestureLayer
            if locked {
                VStack {
                    Spacer()
                    GlassCircleButton(icon: "lock-open", size: 54, iconSize: 24) {
                        locked = false
                        showControls()
                    }
                    .padding(.bottom, 36)
                }
            } else if controlsVisible {
                controls
                    .transition(.opacity)
            }
            if let gestureLabel {
                Text(gestureLabel)
                    .font(.headline.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 18).padding(.vertical, 10)
                    .liquidGlass(cornerRadius: 20)
            }
            if let toast {
                VStack {
                    Text(toast)
                        .font(.subheadline.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16).padding(.vertical, 10)
                        .liquidGlass(cornerRadius: 20, tint: EVPTheme.orange)
                        .padding(.top, 60)
                    Spacer()
                }
            }
            if let error = controller.errorMessage {
                VStack(spacing: 14) {
                    PhIcon(name: "info", size: 40).foregroundStyle(EVPTheme.orangeLight)
                    Text("Could not play this video").font(.headline).foregroundStyle(.white)
                    Text(error).font(.subheadline).foregroundStyle(.white.opacity(0.7))
                        .multilineTextAlignment(.center)
                    Button("Close") { dismiss() }
                        .font(.headline).foregroundStyle(.white)
                        .padding(.horizontal, 22).padding(.vertical, 10)
                        .liquidGlass(cornerRadius: 22, tint: EVPTheme.orange)
                }
                .padding(28)
                .liquidGlass(cornerRadius: 28)
                .padding(.horizontal, 32)
            }
        }
        .statusBarHidden(!controlsVisible || locked)
        .onAppear {
            let storeRef = store
            let itemID = item.id
            let remember = rememberPosition
            controller.onProgress = { [weak storeRef] position, duration in
                guard remember else { return }
                storeRef?.recordProgress(id: itemID, position: position, duration: duration)
            }
            showControls()
        }
        .onDisappear {
            controller.stop()
            setOrientation(.portrait)
        }
        .sheet(isPresented: $showAudio) { audioSheet }
        .sheet(isPresented: $showSubtitles) { subtitleSheet }
        .sheet(isPresented: $showSpeed) { speedSheet }
        .sheet(isPresented: $showInfo) { infoSheet }
    }

    // MARK: - Controls (no logo over video, no Settings button)

    private var controls: some View {
        VStack(spacing: 0) {
            HStack(alignment: .top, spacing: 12) {
                GlassCircleButton(icon: "caret-left") { dismiss() }
                VStack(alignment: .leading, spacing: 3) {
                    Text(item.title).font(.headline.bold()).foregroundStyle(.white).lineLimit(1)
                    Text("\(item.formatBadge) · \(item.folderName)")
                        .font(.caption).foregroundStyle(.white.opacity(0.75))
                }
                .padding(.horizontal, 16).padding(.vertical, 10)
                .liquidGlass(cornerRadius: 22)
                Spacer()
                // Rotate sits beside Lock, as approved.
                GlassCircleButton(icon: "arrows-clockwise") { toggleOrientation() }
                GlassCircleButton(icon: "lock") {
                    locked = true
                    controlsVisible = false
                }
                Menu {
                    Button { showInfo = true } label: { Label("Video Info", systemImage: "info.circle") }
                    Button { Task { await screenshot() } } label: {
                        Label("Save Screenshot", systemImage: "camera")
                    }
                    Button { store.addToPlaylist(item); showToast("Added to Playlist") } label: {
                        Label("Add to Playlist", systemImage: "list.bullet")
                    }
                    ShareLink(item: url) { Label("Share", systemImage: "square.and.arrow.up") }
                } label: {
                    PhIcon(name: "dots-three-vertical", size: 21)
                        .foregroundStyle(.white)
                        .frame(width: 46, height: 46)
                        .liquidGlass(cornerRadius: 23)
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 10)

            Spacer()

            HStack(spacing: 34) {
                skipButton(icon: "rewind", delta: -seekStep)
                Button { controller.togglePlay(); showControls() } label: {
                    PhIcon(name: controller.isPlaying ? "pause" : "play", size: 34)
                        .foregroundStyle(.white)
                        .frame(width: 78, height: 78)
                        .liquidGlass(cornerRadius: 39, tint: EVPTheme.orange)
                }
                .buttonStyle(.plain)
                skipButton(icon: "fast-forward", delta: seekStep)
            }

            Spacer()

            bottomCapsule
                .padding(.horizontal, 16)
                .padding(.bottom, 14)
        }
    }

    private func skipButton(icon: String, delta: TimeInterval) -> some View {
        Button { controller.skip(by: delta); showControls() } label: {
            VStack(spacing: 1) {
                PhIcon(name: icon, size: 24)
                Text("\(Int(seekStep))s").font(.caption2.bold())
            }
            .foregroundStyle(.white)
            .frame(width: 62, height: 62)
            .liquidGlass(cornerRadius: 31, tint: EVPTheme.orange.opacity(0.6))
        }
        .buttonStyle(.plain)
    }

    private var bottomCapsule: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                Text(formatTime(controller.currentTime))
                    .font(.subheadline.bold()).foregroundStyle(.white)
                    .monospacedDigit()
                SeekBar(value: controller.currentTime, total: controller.totalTime) { target in
                    controller.seek(to: target)
                    showControls()
                }
                Text(formatTime(controller.totalTime))
                    .font(.subheadline.bold()).foregroundStyle(.white)
                    .monospacedDigit()
            }
            HStack(spacing: 10) {
                pillButton(icon: "speaker-high",
                           label: "Audio · \(selectedAudioShort)",
                           active: false) { showAudio = true }
                pillButton(icon: "closed-captioning",
                           label: controller.selectedSubtitleID == nil ? "CC · Off" : "CC · On",
                           active: controller.selectedSubtitleID != nil) { showSubtitles = true }
                pillButton(icon: "gauge",
                           label: String(format: "%.2gx", controller.rate),
                           active: controller.rate != 1) { showSpeed = true }
                Spacer()
                PhIcon(name: "speaker-high", size: 18).foregroundStyle(.white.opacity(0.8))
                Slider(value: Binding(get: { Double(controller.volume) },
                                      set: { controller.setVolume(Float($0)) }),
                       in: 0...1)
                    .frame(width: 90)
                    .tint(.white)
                GlassCircleButton(icon: isLandscape ? "corners-in" : "corners-out",
                                  size: 42, iconSize: 19) { toggleOrientation() }
            }
        }
        .padding(.horizontal, 18).padding(.vertical, 14)
        .liquidGlass(cornerRadius: 30)
    }

    private var selectedAudioShort: String {
        controller.audioTracks.first { $0.id == controller.selectedAudioID }?.shortLabel ?? "—"
    }

    private func pillButton(icon: String, label: String, active: Bool,
                            action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 7) {
                PhIcon(name: icon, size: 18)
                Text(label).font(.subheadline.bold())
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 14).padding(.vertical, 9)
            .liquidGlass(cornerRadius: 20, tint: active ? EVPTheme.orange : nil)
        }
        .buttonStyle(.plain)
    }

    // MARK: - Sheets

    private var audioSheet: some View {
        trackSheet(title: "Audio Track") {
            if controller.audioTracks.isEmpty {
                Text("This video has one audio track.").foregroundStyle(.white.opacity(0.7))
            }
            ForEach(controller.audioTracks) { option in
                sheetRow(label: option.label,
                         selected: option.id == controller.selectedAudioID) {
                    controller.selectAudio(option)
                    showAudio = false
                }
            }
        }
    }

    private var subtitleSheet: some View {
        trackSheet(title: "Subtitles") {
            sheetRow(label: "Off", selected: controller.selectedSubtitleID == nil) {
                controller.selectSubtitle(nil)
                showSubtitles = false
            }
            if controller.subtitles.isEmpty {
                Text("No subtitle tracks in this video.").foregroundStyle(.white.opacity(0.7))
            }
            ForEach(controller.subtitles) { option in
                sheetRow(label: option.label,
                         selected: option.id == controller.selectedSubtitleID) {
                    controller.selectSubtitle(option)
                    showSubtitles = false
                }
            }
        }
    }

    private var speedSheet: some View {
        trackSheet(title: "Playback Speed") {
            ForEach([Float(0.5), 0.75, 1.0, 1.25, 1.5, 2.0], id: \.self) { value in
                sheetRow(label: String(format: "%.2gx", value),
                         selected: controller.rate == value) {
                    controller.setRate(value)
                    showSpeed = false
                }
            }
        }
    }

    private var infoSheet: some View {
        trackSheet(title: "Video Info") {
            ForEach(controller.videoInfo, id: \.0) { row in
                HStack {
                    Text(row.0).foregroundStyle(.white.opacity(0.65))
                    Spacer()
                    Text(row.1).foregroundStyle(.white).bold()
                }
                .padding(.vertical, 6)
            }
        }
    }

    private func trackSheet<Content: View>(title: String,
                                           @ViewBuilder content: () -> Content) -> some View {
        ZStack {
            EVPTheme.background.ignoresSafeArea()
            VStack(alignment: .leading, spacing: 8) {
                Text(title).font(.title3.bold()).foregroundStyle(.white)
                    .padding(.bottom, 8)
                ScrollView { VStack(spacing: 8) { content() } }
            }
            .padding(22)
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }

    private func sheetRow(label: String, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                Text(label).foregroundStyle(.white).font(.body)
                Spacer()
                if selected {
                    PhIcon(name: "check", size: 20).foregroundStyle(EVPTheme.orangeLight)
                }
            }
            .padding(.horizontal, 16).padding(.vertical, 13)
            .liquidGlass(cornerRadius: 18, tint: selected ? EVPTheme.orange.opacity(0.5) : nil)
        }
        .buttonStyle(.plain)
    }

    // MARK: - Gestures

    private var gestureLayer: some View {
        GeometryReader { geo in
            Color.clear
                .contentShape(Rectangle())
                .onTapGesture(count: 2) { location in
                    guard gesturesEnabled, !locked else { return }
                    if location.x < geo.size.width / 3 {
                        controller.skip(by: -seekStep)
                        flashLabel("−\(Int(seekStep))s")
                    } else if location.x > geo.size.width * 2 / 3 {
                        controller.skip(by: seekStep)
                        flashLabel("+\(Int(seekStep))s")
                    } else {
                        controller.togglePlay()
                    }
                    showControls()
                }
                .onTapGesture(count: 1) {
                    guard !locked else { return }
                    controlsVisible.toggle()
                    if controlsVisible { showControls() }
                }
                .gesture(
                    DragGesture(minimumDistance: 24)
                        .onChanged { value in
                            guard gesturesEnabled, !locked else { return }
                            let dx = value.translation.width
                            let dy = value.translation.height
                            if abs(dx) > abs(dy) * 1.4 {
                                let delta = Double(dx) / 8
                                flashLabel("\(delta >= 0 ? "+" : "")\(Int(delta))s · \(formatTime(controller.currentTime + delta))")
                            } else if value.startLocation.x < geo.size.width / 2 {
                                let brightness = min(max(UIScreen.main.brightness - dy / 600, 0.05), 1)
                                UIScreen.main.brightness = brightness
                                flashLabel("Brightness \(Int(brightness * 100))%")
                            } else {
                                let volume = min(max(controller.volume - Float(dy) / 400, 0), 1)
                                controller.setVolume(volume)
                                flashLabel("Volume \(Int(volume * 100))%")
                            }
                        }
                        .onEnded { value in
                            guard gesturesEnabled, !locked else { return }
                            let dx = value.translation.width
                            let dy = value.translation.height
                            if abs(dx) > abs(dy) * 1.4 {
                                controller.skip(by: Double(dx) / 8)
                            }
                            gestureLabel = nil
                            showControls()
                        }
                )
        }
    }

    // MARK: - Helpers

    private func showControls() {
        controlsVisible = true
        hideTask?.cancel()
        hideTask = Task {
            try? await Task.sleep(nanoseconds: 4_000_000_000)
            if !Task.isCancelled, controller.isPlaying, !locked {
                withAnimation(.easeOut(duration: 0.3)) { controlsVisible = false }
            }
        }
    }

    private func flashLabel(_ text: String) { gestureLabel = text }

    private func showToast(_ text: String) {
        toast = text
        Task {
            try? await Task.sleep(nanoseconds: 2_000_000_000)
            toast = nil
        }
    }

    private func screenshot() async {
        let ok = await controller.saveScreenshot()
        showToast(ok ? "Screenshot saved to Photos" : "Could not save screenshot")
    }

    private func toggleOrientation() {
        isLandscape.toggle()
        setOrientation(isLandscape ? .landscapeRight : .portrait)
        showControls()
    }

    private func setOrientation(_ orientation: UIInterfaceOrientationMask) {
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene else { return }
        scene.requestGeometryUpdate(.iOS(interfaceOrientations: orientation)) { _ in }
        scene.windows.first?.rootViewController?.setNeedsUpdateOfSupportedInterfaceOrientations()
    }
}

struct SeekBar: View {
    let value: TimeInterval
    let total: TimeInterval
    let onSeek: (TimeInterval) -> Void
    @State private var scrubbing: Double?

    var body: some View {
        GeometryReader { geo in
            let fraction = total > 0 ? min(max((scrubbing ?? value) / total, 0), 1) : 0
            ZStack(alignment: .leading) {
                Capsule().fill(.white.opacity(0.28)).frame(height: 6)
                Capsule().fill(EVPTheme.orange)
                    .frame(width: geo.size.width * fraction, height: 6)
                Circle().fill(.white)
                    .frame(width: 16, height: 16)
                    .shadow(color: .black.opacity(0.4), radius: 4)
                    .offset(x: max(0, geo.size.width * fraction - 8))
            }
            .frame(height: 28)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { drag in
                        guard total > 0 else { return }
                        let f = min(max(drag.location.x / geo.size.width, 0), 1)
                        scrubbing = f * total
                    }
                    .onEnded { drag in
                        guard total > 0 else { return }
                        let f = min(max(drag.location.x / geo.size.width, 0), 1)
                        onSeek(f * total)
                        scrubbing = nil
                    }
            )
        }
        .frame(height: 28)
    }
}

import Foundation
import MobileVLCKit
import Photos
import SwiftUI
import UIKit

struct AudioTrackOption: Identifiable {
    let id: Int32          // VLCMediaPlayer audio track index
    let name: String
    var label: String { name.isEmpty ? "Audio \(id)" : name }
    var shortLabel: String {
        let first = name.split(separator: " ").first.map(String.init) ?? ""
        return first.isEmpty ? "Audio" : first
    }
}

struct SubtitleOption: Identifiable {
    let id: String         // VLCMediaPlayer subtitle index, as string
    let index: Int32
    let name: String
    var label: String { name.isEmpty ? "Subtitles" : name }
}

/// Playback engine: MobileVLCKit (libVLC) by VideoLAN, LGPL-2.1-or-later.
/// This is what makes MKV / dual-audio / embedded + external subtitles work
/// on a real iPhone. All EVP UI lives outside this file.
@MainActor
final class PlayerController: NSObject, ObservableObject, VLCMediaPlayerDelegate {
    @Published var isPlaying = false
    @Published var currentTime: TimeInterval = 0
    @Published var totalTime: TimeInterval = 0
    @Published var errorMessage: String?
    @Published var audioTracks: [AudioTrackOption] = []
    @Published var selectedAudioID: Int32?
    @Published var subtitles: [SubtitleOption] = []
    @Published var selectedSubtitleID: String?
    @Published var rate: Float = 1.0
    @Published var volume: Float = 1.0
    @Published var isReady = false

    let player = VLCMediaPlayer()
    private let url: URL
    private let resumeAt: TimeInterval
    private var didStart = false
    private var didApplyPreferences = false
    private var timer: Timer?
    var onProgress: ((TimeInterval, TimeInterval) -> Void)?

    init(url: URL, resumeAt: TimeInterval) {
        self.url = url
        self.resumeAt = resumeAt
        super.init()
        player.delegate = self
        let media = VLCMedia(url: url)
        // Subtitle size from Settings (libVLC freetype relative size).
        let size = UserDefaults.standard.double(forKey: "evp.subtitleSize")
        if size > 0 {
            media.addOption("--freetype-rel-fontsize=\(max(10, min(40, Int(size))))")
        }
        player.media = media
    }

    /// Called once the video surface view exists (drawable must be set
    /// before play, or libVLC has nowhere to draw).
    func attachSurface(_ view: UIView) {
        guard player.drawable == nil else { return }
        player.drawable = view
        start()
    }

    private func start() {
        guard !didStart else { return }
        didStart = true
        player.play()
        // External subtitle file sitting next to the video (Downloads).
        for ext in ["srt", "ass", "ssa", "vtt"] {
            let sidecar = url.deletingPathExtension().appendingPathExtension(ext)
            if FileManager.default.fileExists(atPath: sidecar.path) {
                player.addPlaybackSlave(sidecar, type: .subtitle, enforce: false)
                break
            }
        }
        timer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.tick() }
        }
    }

    private func tick() {
        let ms = player.time.intValue
        if ms > 0 { currentTime = TimeInterval(ms) / 1000 }
        if let length = player.media?.length.intValue, length > 0 {
            totalTime = TimeInterval(length) / 1000
        }
        if isPlaying { onProgress?(currentTime, totalTime) }
    }

    func play() { player.play() }
    func pause() { player.pause() }
    func togglePlay() { isPlaying ? pause() : play() }

    func seek(to time: TimeInterval) {
        let clamped = min(max(time, 0), max(totalTime, 0))
        currentTime = clamped
        if totalTime > 0 {
            player.position = Float(clamped / totalTime)
        }
    }
    func skip(by delta: TimeInterval) { seek(to: currentTime + delta) }

    func setRate(_ newRate: Float) {
        rate = newRate
        player.rate = newRate
    }

    func setVolume(_ newVolume: Float) {
        volume = min(max(newVolume, 0), 1)
        player.audio?.volume = Int32(volume * 100)
    }

    func selectAudio(_ option: AudioTrackOption) {
        player.currentAudioTrackIndex = option.id
        selectedAudioID = option.id
    }

    func selectSubtitle(_ option: SubtitleOption?) {
        player.currentVideoSubTitleIndex = option?.index ?? -1
        selectedSubtitleID = option?.id
    }

    func stop() {
        onProgress?(currentTime, totalTime)
        timer?.invalidate()
        timer = nil
        player.stop()
    }

    /// Screenshot of the current frame, saved to Photos.
    func saveScreenshot() async -> Bool {
        let path = NSTemporaryDirectory() + "evp-screenshot-\(UUID().uuidString).png"
        player.saveVideoSnapshot(at: path, withWidth: 0, andHeight: 0)
        var image: UIImage?
        for _ in 0..<20 {
            if let loaded = UIImage(contentsOfFile: path) { image = loaded; break }
            try? await Task.sleep(nanoseconds: 150_000_000)
        }
        guard let image else { return false }
        let status = await PHPhotoLibrary.requestAuthorization(for: .addOnly)
        guard status == .authorized || status == .limited else { return false }
        do {
            try await PHPhotoLibrary.shared().performChanges {
                PHAssetChangeRequest.creationRequestForAsset(from: image)
            }
            return true
        } catch {
            return false
        }
    }

    var videoInfo: [(String, String)] {
        var rows: [(String, String)] = []
        rows.append(("Duration", formatTime(totalTime)))
        let size = player.videoSize
        if size.width > 0 { rows.append(("Resolution", "\(Int(size.width)) × \(Int(size.height))")) }
        rows.append(("Audio tracks", "\(audioTracks.count)"))
        rows.append(("Subtitle tracks", "\(subtitles.count)"))
        rows.append(("Engine", "MobileVLCKit (libVLC)"))
        return rows
    }

    // MARK: - VLCMediaPlayerDelegate

    nonisolated func mediaPlayerStateChanged(_ aNotification: Notification) {
        Task { @MainActor in self.handleStateChange() }
    }

    nonisolated func mediaPlayerTimeChanged(_ aNotification: Notification) {
        Task { @MainActor in self.tick() }
    }

    private func handleStateChange() {
        switch player.state {
        case .playing:
            isPlaying = true
            isReady = true
            tick()
            refreshTracks()
            if !didApplyPreferences {
                didApplyPreferences = true
                if resumeAt > 5 { seek(to: resumeAt) }
                applyPreferences()
                if rate != 1 { player.rate = rate }
                setVolume(volume)
            }
        case .paused:
            isPlaying = false
        case .ended:
            isPlaying = false
            onProgress?(totalTime, totalTime)
        case .error:
            isPlaying = false
            errorMessage = "This video could not be played."
        case .esAdded:
            refreshTracks()
        default:
            break
        }
    }

    private func refreshTracks() {
        // Index 0 in both lists is libVLC's fake "Disabled" track — skip it.
        let audioNames = (player.audioTrackNames as? [String]) ?? []
        let audioIndexes = (player.audioTrackIndexes as? [NSNumber]) ?? []
        audioTracks = zip(audioIndexes, audioNames).dropFirst().map {
            AudioTrackOption(id: $0.0.int32Value, name: $0.1)
        }
        let currentAudio = player.currentAudioTrackIndex
        selectedAudioID = audioTracks.contains { $0.id == currentAudio }
            ? currentAudio : audioTracks.first?.id

        let subNames = (player.videoSubTitlesNames as? [String]) ?? []
        let subIndexes = (player.videoSubTitlesIndexes as? [NSNumber]) ?? []
        subtitles = zip(subIndexes, subNames).dropFirst().map {
            SubtitleOption(id: "\($0.0.int32Value)", index: $0.0.int32Value, name: $0.1)
        }
        let currentSub = player.currentVideoSubTitleIndex
        selectedSubtitleID = subtitles.contains { $0.index == currentSub }
            ? "\(currentSub)" : nil
    }

    private func applyPreferences() {
        let defaults = UserDefaults.standard
        // Preferred audio language (Settings → Audio): VLC track names
        // usually carry the language, e.g. "English" / "Hindi".
        let preferred = defaults.string(forKey: "evp.preferredAudioLanguage") ?? ""
        if !preferred.isEmpty {
            let wanted = Locale.current.localizedString(forLanguageCode: preferred) ?? preferred
            if let match = audioTracks.first(where: {
                $0.name.localizedCaseInsensitiveContains(wanted)
                    || $0.name.localizedCaseInsensitiveContains(preferred)
            }) {
                selectAudio(match)
            }
        }
        // Subtitles on by default (Settings → Subtitles).
        let subtitlesOn = defaults.object(forKey: "evp.subtitlesDefaultOn") as? Bool ?? true
        if subtitlesOn, selectedSubtitleID == nil, let first = subtitles.first {
            selectSubtitle(first)
        } else if !subtitlesOn {
            selectSubtitle(nil)
        }
    }
}

/// Hosts the libVLC video surface in SwiftUI.
/// No EVP logo is drawn over the video.
struct VLCPlayerSurface: UIViewRepresentable {
    let controller: PlayerController
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .black
        controller.attachSurface(view)
        return view
    }
    func updateUIView(_ uiView: UIView, context: Context) {}
}

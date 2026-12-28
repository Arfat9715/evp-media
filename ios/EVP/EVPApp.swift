import AVFoundation
import SwiftUI

@main
struct EVPApp: App {
    @StateObject private var store = LibraryStore()

    init() {
        // Background audio + PiP playback.
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback)
        try? AVAudioSession.sharedInstance().setActive(true)
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
        }
    }
}

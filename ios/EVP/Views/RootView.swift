import Photos
import SwiftUI

struct RootView: View {
    @EnvironmentObject var store: LibraryStore
    @State private var tab = 0
    @State private var playing: VideoItem?
    @State private var playingURL: URL?
    @State private var preparing = false
    @State private var prepareError: String?
    @AppStorage("evp.askedPermission") private var askedPermission = false

    private var needsPermissionPrompt: Bool {
        !askedPermission && store.authorization == .notDetermined
    }

    var body: some View {
        ZStack {
            background
            NavigationStack {
                ZStack {
                    Group {
                        switch tab {
                        case 0: LibraryView(playing: $playing)
                        case 1: FoldersView()
                        case 2: FavoritesView(playing: $playing)
                        default: SettingsView()
                        }
                    }
                    VStack {
                        Spacer()
                        tabBar
                    }
                }
                .navigationDestination(for: VideoFolder.self) { folder in
                    FolderDetailView(folder: folder, playing: $playing)
                        .background(background)
                }
                .toolbar(.hidden, for: .navigationBar)
            }
            if needsPermissionPrompt {
                permissionDialog
            }
            if preparing {
                VStack(spacing: 12) {
                    ProgressView().tint(EVPTheme.orangeLight)
                    Text("Preparing video…").foregroundStyle(.white).font(.subheadline.bold())
                }
                .padding(24)
                .liquidGlass(cornerRadius: 24)
            }
        }
        .preferredColorScheme(.dark)
        .task {
            if store.authorization == .authorized || store.authorization == .limited {
                askedPermission = true
                await store.reload()
            } else if askedPermission {
                await store.reload()
            }
        }
        .onChange(of: playing) { _, item in
            guard let item else { return }
            Task { await prepare(item) }
        }
        .fullScreenCover(item: Binding(
            get: { playingURL.map { PlayableVideo(item: playing!, url: $0) } },
            set: { if $0 == nil { playingURL = nil; playing = nil } }
        )) { playable in
            PlayerView(item: playable.item, url: playable.url,
                       resumeAt: store.progress[playable.item.id]?.position ?? 0)
                .environmentObject(store)
        }
        .alert("Could not open video", isPresented: Binding(
            get: { prepareError != nil }, set: { if !$0 { prepareError = nil } }
        )) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(prepareError ?? "")
        }
        .alert("Something went wrong", isPresented: Binding(
            get: { store.errorMessage != nil }, set: { if !$0 { store.errorMessage = nil } }
        )) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(store.errorMessage ?? "")
        }
    }

    private func prepare(_ item: VideoItem) async {
        preparing = true
        defer { preparing = false }
        do {
            playingURL = try await store.playableURL(for: item)
        } catch {
            prepareError = error.localizedDescription
            playing = nil
        }
    }

    private var background: some View {
        ZStack {
            EVPTheme.background.ignoresSafeArea()
            RadialGradient(colors: [EVPTheme.orange.opacity(0.20), .clear],
                           center: .topTrailing, startRadius: 40, endRadius: 420)
                .ignoresSafeArea()
            RadialGradient(colors: [Color.purple.opacity(0.16), .clear],
                           center: .bottomLeading, startRadius: 40, endRadius: 460)
                .ignoresSafeArea()
        }
    }

    private var tabBar: some View {
        HStack(spacing: 4) {
            tabButton(0, icon: "video-camera", label: "Library")
            tabButton(1, icon: "folder", label: "Folders")
            tabButton(2, icon: "heart", label: "Favorites")
            tabButton(3, icon: "sun", label: "Settings")
        }
        .padding(8)
        .liquidGlass(cornerRadius: 36)
        .padding(.horizontal, 18)
        .padding(.bottom, 10)
    }

    private func tabButton(_ index: Int, icon: String, label: String) -> some View {
        Button { tab = index } label: {
            VStack(spacing: 3) {
                PhIcon(name: icon, size: 23)
                Text(label).font(.caption2.bold())
            }
            .foregroundStyle(tab == index ? .white : .white.opacity(0.55))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 9)
            .background {
                if tab == index {
                    Capsule().fill(EVPTheme.orange.gradient)
                        .shadow(color: EVPTheme.orange.opacity(0.5), radius: 10, y: 4)
                }
            }
        }
        .buttonStyle(.plain)
    }

    /// Small native-style first-open dialog: just Allow / Don't Allow.
    private var permissionDialog: some View {
        ZStack {
            Color.black.opacity(0.55).ignoresSafeArea()
            VStack(spacing: 0) {
                Image("BucketLogo").resizable().scaledToFit()
                    .frame(width: 54, height: 54)
                    .padding(.top, 22)
                Text("EVP Media Would Like to Access Your Videos")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 22)
                    .padding(.top, 12)
                Text("Your videos stay on your iPhone. EVP only shows and plays them.")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.65))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 22)
                    .padding(.top, 6)
                    .padding(.bottom, 20)
                Divider().overlay(.white.opacity(0.18))
                HStack(spacing: 0) {
                    Button("Don't Allow") {
                        askedPermission = true
                        Task { await store.reload() }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 15)
                    .foregroundStyle(.white.opacity(0.85))
                    Divider().frame(height: 48).overlay(.white.opacity(0.18))
                    Button("Allow") {
                        askedPermission = true
                        Task { await store.requestAccess() }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 15)
                    .font(.body.bold())
                    .foregroundStyle(EVPTheme.orangeLight)
                }
            }
            .frame(width: 290)
            .liquidGlass(cornerRadius: 28)
        }
    }
}

struct PlayableVideo: Identifiable {
    let item: VideoItem
    let url: URL
    var id: String { item.id + url.path }
}

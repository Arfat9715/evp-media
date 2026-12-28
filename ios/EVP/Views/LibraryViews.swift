import AVFoundation
import Photos
import SwiftUI
import UniformTypeIdentifiers

struct ThumbnailView: View {
    let item: VideoItem
    @EnvironmentObject var store: LibraryStore
    @State private var image: UIImage?

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.16, green: 0.12, blue: 0.30),
                                    Color(red: 0.45, green: 0.16, blue: 0.10)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            if let image {
                Image(uiImage: image).resizable().scaledToFill()
            } else {
                PhIcon(name: "film-strip", size: 30).foregroundStyle(.white.opacity(0.5))
            }
        }
        .clipped()
        .task(id: item.id) { await load() }
    }

    private func load() async {
        if let asset = store.asset(for: item) {
            let options = PHImageRequestOptions()
            options.isNetworkAccessAllowed = true
            options.deliveryMode = .opportunistic
            let target = CGSize(width: 480, height: 270)
            image = await withCheckedContinuation { continuation in
                var resumed = false
                PHImageManager.default().requestImage(
                    for: asset, targetSize: target, contentMode: .aspectFill, options: options
                ) { result, info in
                    let degraded = (info?[PHImageResultIsDegradedKey] as? Bool) ?? false
                    if !resumed, !degraded || result == nil {
                        resumed = true
                        continuation.resume(returning: result)
                    } else if !resumed, degraded, let result {
                        // Show the fast thumbnail, keep waiting for the sharp one.
                        Task { @MainActor in self.image = result }
                    }
                }
            }
        } else if case .file(let path) = item.source {
            let url = LibraryStore.documentsURL.appendingPathComponent(path)
            image = await Task.detached {
                let asset = AVURLAsset(url: url)
                let generator = AVAssetImageGenerator(asset: asset)
                generator.appliesPreferredTrackTransform = true
                generator.maximumSize = CGSize(width: 480, height: 270)
                if let cg = try? generator.copyCGImage(at: CMTime(seconds: 1, preferredTimescale: 600),
                                                       actualTime: nil) {
                    return UIImage(cgImage: cg)
                }
                return nil
            }.value
        }
    }
}

struct VideoCard: View {
    let item: VideoItem
    var progressFraction: Double? = nil
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 8) {
                ZStack(alignment: .topLeading) {
                    ThumbnailView(item: item)
                        .aspectRatio(16 / 9, contentMode: .fit)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    Text(item.formatBadge)
                        .font(.caption2.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8).padding(.vertical, 4)
                        .background(EVPTheme.orange, in: Capsule())
                        .padding(8)
                    VStack {
                        Spacer()
                        HStack {
                            Spacer()
                            Text(formatTime(item.duration))
                                .font(.caption.bold())
                                .foregroundStyle(.white)
                                .padding(.horizontal, 8).padding(.vertical, 4)
                                .background(.black.opacity(0.55), in: Capsule())
                                .padding(8)
                        }
                    }
                }
                .overlay(alignment: .bottom) {
                    if let progressFraction {
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                Capsule().fill(.white.opacity(0.25))
                                Capsule().fill(EVPTheme.orange)
                                    .frame(width: geo.size.width * progressFraction)
                            }
                        }
                        .frame(height: 4)
                        .padding(.horizontal, 8)
                        .padding(.bottom, 6)
                    }
                }
                Text(item.title)
                    .font(.subheadline.bold())
                    .foregroundStyle(.white)
                    .lineLimit(1)
                Text(item.folderName)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.55))
                    .lineLimit(1)
            }
        }
        .buttonStyle(.plain)
    }
}

struct SectionHeader: View {
    let title: String
    var body: some View {
        Text(title)
            .font(.title3.bold())
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct LibraryView: View {
    @EnvironmentObject var store: LibraryStore
    @Binding var playing: VideoItem?
    @State private var search = ""
    @State private var importing = false
    @State private var sortNewest = true

    private var filtered: [VideoItem] {
        var list = store.videos
        if !search.isEmpty {
            list = list.filter { $0.title.localizedCaseInsensitiveContains(search)
                || $0.folderName.localizedCaseInsensitiveContains(search) }
        }
        return list.sorted {
            sortNewest ? ($0.createdAt ?? .distantPast) > ($1.createdAt ?? .distantPast)
                       : $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                header
                searchBar
                if search.isEmpty, !store.continueWatching.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        SectionHeader(title: "Continue Watching")
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 14) {
                                ForEach(store.continueWatching) { item in
                                    VideoCard(item: item,
                                              progressFraction: store.progress[item.id]?.fraction) {
                                        playing = item
                                    }
                                    .frame(width: 240)
                                }
                            }
                        }
                    }
                }
                if search.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        SectionHeader(title: "Folders")
                        HStack(spacing: 12) {
                            ForEach(store.folders.prefix(3)) { folder in
                                NavigationLink(value: folder) { FolderCard(folder: folder) }
                                    .buttonStyle(.plain)
                            }
                        }
                    }
                }
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        SectionHeader(title: "All Videos")
                        Button(sortNewest ? "Newest" : "Name") { sortNewest.toggle() }
                            .font(.subheadline.bold())
                            .foregroundStyle(EVPTheme.orangeLight)
                    }
                    if filtered.isEmpty {
                        emptyState
                    } else {
                        LazyVGrid(columns: [GridItem(.flexible(), spacing: 14),
                                            GridItem(.flexible(), spacing: 14)], spacing: 18) {
                            ForEach(filtered) { item in
                                VideoCard(item: item,
                                          progressFraction: store.progress[item.id]?.fraction) {
                                    playing = item
                                }
                                .contextMenu { itemMenu(item) }
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, 18)
            .padding(.bottom, 110)
        }
        .fileImporter(isPresented: $importing,
                      allowedContentTypes: [.movie, .video, .mpeg4Movie, .quickTimeMovie],
                      allowsMultipleSelection: true) { result in
            if case .success(let urls) = result {
                Task { await store.importFiles(urls) }
            }
        }
    }

    @ViewBuilder
    private func itemMenu(_ item: VideoItem) -> some View {
        Button {
            store.toggleFavorite(item)
        } label: {
            Label(store.favorites.contains(item.id) ? "Remove from Favorites" : "Add to Favorites",
                  systemImage: "heart")
        }
        Button { store.addToPlaylist(item) } label: {
            Label("Add to Playlist", systemImage: "list.bullet")
        }
    }

    private var header: some View {
        HStack(spacing: 14) {
            Image("BucketLogo").resizable().scaledToFit().frame(width: 52, height: 52)
            VStack(alignment: .leading, spacing: 2) {
                Text("EVP ") .font(.title.bold()).foregroundStyle(.white)
                + Text("Media").font(.title.bold()).foregroundStyle(EVPTheme.orangeLight)
                Text("\(store.videos.count) videos · \(store.folders.count) folders")
                    .font(.subheadline).foregroundStyle(.white.opacity(0.6))
            }
            Spacer()
            GlassCircleButton(icon: "plus") { importing = true }
                .accessibilityLabel("Import videos")
        }
        .padding(.top, 8)
    }

    private var searchBar: some View {
        HStack(spacing: 10) {
            PhIcon(name: "magnifying-glass", size: 20).foregroundStyle(.white.opacity(0.6))
            TextField("Search videos, folders…", text: $search)
                .foregroundStyle(.white)
                .autocorrectionDisabled()
            if !search.isEmpty {
                Button { search = "" } label: {
                    PhIcon(name: "x", size: 16).foregroundStyle(.white.opacity(0.6))
                }
            }
        }
        .padding(.horizontal, 16).padding(.vertical, 13)
        .liquidGlass(cornerRadius: 28)
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            PhIcon(name: "film-strip", size: 44).foregroundStyle(.white.opacity(0.4))
            Text(store.authorization == .denied || store.authorization == .restricted
                 ? "Video access is off. You can still import videos with the + button, or allow access in iOS Settings."
                 : "No videos yet. Tap + to import a video file.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.65))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(28)
        .liquidGlass(cornerRadius: 24)
    }
}

struct FolderCard: View {
    let folder: VideoFolder
    private var tint: Color {
        switch folder.tintName {
        case "blue": return Color(red: 0.25, green: 0.4, blue: 1.0)
        case "pink": return Color(red: 0.95, green: 0.25, blue: 0.55)
        default: return EVPTheme.orange
        }
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            PhIcon(name: folder.icon, size: 24)
                .foregroundStyle(.white)
                .frame(width: 48, height: 48)
                .background(tint.gradient, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            Text(folder.name).font(.subheadline.bold()).foregroundStyle(.white).lineLimit(1)
            Text("\(folder.count) videos").font(.caption).foregroundStyle(.white.opacity(0.55))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .liquidGlass(cornerRadius: 24)
    }
}

struct FoldersView: View {
    @EnvironmentObject var store: LibraryStore
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Folders").font(.largeTitle.bold()).foregroundStyle(.white)
                LazyVGrid(columns: [GridItem(.flexible(), spacing: 14),
                                    GridItem(.flexible(), spacing: 14)], spacing: 14) {
                    ForEach(store.folders) { folder in
                        NavigationLink(value: folder) { FolderCard(folder: folder) }
                            .buttonStyle(.plain)
                    }
                }
            }
            .padding(.horizontal, 18)
            .padding(.bottom, 110)
        }
    }
}

struct FolderDetailView: View {
    let folder: VideoFolder
    @Binding var playing: VideoItem?
    @EnvironmentObject var store: LibraryStore
    var body: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 14),
                                GridItem(.flexible(), spacing: 14)], spacing: 18) {
                ForEach(store.videos(in: folder)) { item in
                    VideoCard(item: item, progressFraction: store.progress[item.id]?.fraction) {
                        playing = item
                    }
                }
            }
            .padding(.horizontal, 18)
            .padding(.bottom, 110)
        }
        .navigationTitle(folder.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct FavoritesView: View {
    @EnvironmentObject var store: LibraryStore
    @Binding var playing: VideoItem?
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                Text("Favorites").font(.largeTitle.bold()).foregroundStyle(.white)
                if store.favoriteItems.isEmpty && store.playlistItems.isEmpty {
                    Text("Long-press a video in the Library to add it here.")
                        .foregroundStyle(.white.opacity(0.65))
                        .frame(maxWidth: .infinity)
                        .padding(28)
                        .liquidGlass(cornerRadius: 24)
                }
                if !store.favoriteItems.isEmpty {
                    SectionHeader(title: "Favorites")
                    grid(store.favoriteItems)
                }
                if !store.playlistItems.isEmpty {
                    SectionHeader(title: "Playlist")
                    grid(store.playlistItems)
                }
            }
            .padding(.horizontal, 18)
            .padding(.bottom, 110)
        }
    }
    private func grid(_ items: [VideoItem]) -> some View {
        LazyVGrid(columns: [GridItem(.flexible(), spacing: 14),
                            GridItem(.flexible(), spacing: 14)], spacing: 18) {
            ForEach(items) { item in
                VideoCard(item: item, progressFraction: store.progress[item.id]?.fraction) {
                    playing = item
                }
            }
        }
    }
}

import AVFoundation
import Foundation
import Photos
import SwiftUI
import UniformTypeIdentifiers

@MainActor
final class LibraryStore: ObservableObject {
    @Published var authorization: PHAuthorizationStatus = PHPhotoLibrary.authorizationStatus(for: .readWrite)
    @Published var videos: [VideoItem] = []
    @Published var folders: [VideoFolder] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    @Published var favorites: Set<String> = [] {
        didSet { save(favorites, key: "evp.favorites") }
    }
    @Published var playlist: [String] = [] {
        didSet { save(playlist, key: "evp.playlist") }
    }
    @Published var progress: [String: WatchProgress] = [:] {
        didSet {
            if let data = try? JSONEncoder().encode(progress) {
                UserDefaults.standard.set(data, forKey: "evp.progress")
            }
        }
    }

    private var assetsByID: [String: PHAsset] = [:]

    init() {
        favorites = load(Set<String>.self, key: "evp.favorites") ?? []
        playlist = load([String].self, key: "evp.playlist") ?? []
        if let data = UserDefaults.standard.data(forKey: "evp.progress"),
           let decoded = try? JSONDecoder().decode([String: WatchProgress].self, from: data) {
            progress = decoded
        }
    }

    // MARK: - Permission

    func requestAccess() async {
        authorization = await PHPhotoLibrary.requestAuthorization(for: .readWrite)
        if authorization == .authorized || authorization == .limited {
            await reload()
        }
    }

    // MARK: - Loading

    func reload() async {
        isLoading = true
        defer { isLoading = false }
        var items: [VideoItem] = []
        var folderList: [VideoFolder] = []
        assetsByID = [:]

        if authorization == .authorized || authorization == .limited {
            // All videos from Photos.
            let options = PHFetchOptions()
            options.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
            let result = PHAsset.fetchAssets(with: .video, options: options)
            result.enumerateObjects { asset, _, _ in
                MainActor.assumeIsolated { self.assetsByID[asset.localIdentifier] = asset }
                items.append(VideoItem(
                    id: asset.localIdentifier,
                    title: Self.title(for: asset),
                    duration: asset.duration,
                    source: .photo(assetID: asset.localIdentifier),
                    folderName: "Camera Roll",
                    formatBadge: Self.badge(for: asset),
                    createdAt: asset.creationDate))
            }
            folderList.append(VideoFolder(id: "camera-roll", name: "Camera Roll",
                                          count: result.count, icon: "camera", tintName: "orange"))

            // User albums that contain videos become folders.
            let albums = PHAssetCollection.fetchAssetCollections(with: .album, subtype: .any, options: nil)
            albums.enumerateObjects { collection, _, _ in
                let albumOptions = PHFetchOptions()
                albumOptions.predicate = NSPredicate(format: "mediaType == %d", PHAssetMediaType.video.rawValue)
                let count = PHAsset.fetchAssets(in: collection, options: albumOptions).count
                if count > 0 {
                    folderList.append(VideoFolder(
                        id: collection.localIdentifier,
                        name: collection.localizedTitle ?? "Album",
                        count: count, icon: "film-strip", tintName: "pink"))
                }
            }
        }

        // Imported files (document picker / Files sharing).
        let imported = importedItems()
        items.append(contentsOf: imported)
        folderList.append(VideoFolder(id: "downloads", name: "Downloads",
                                      count: imported.count, icon: "download-simple", tintName: "blue"))

        videos = items
        folders = folderList
    }

    func videos(in folder: VideoFolder) -> [VideoItem] {
        switch folder.id {
        case "camera-roll":
            return videos.filter { !$0.isImported }
        case "downloads":
            return videos.filter { $0.isImported }
        default:
            guard let collection = PHAssetCollection.fetchAssetCollections(
                withLocalIdentifiers: [folder.id], options: nil).firstObject else { return [] }
            var ids = Set<String>()
            let options = PHFetchOptions()
            options.predicate = NSPredicate(format: "mediaType == %d", PHAssetMediaType.video.rawValue)
            PHAsset.fetchAssets(in: collection, options: options).enumerateObjects { asset, _, _ in
                ids.insert(asset.localIdentifier)
            }
            return videos.filter { ids.contains($0.id) }
        }
    }

    var continueWatching: [VideoItem] {
        videos
            .filter { item in
                guard let p = progress[item.id] else { return false }
                return p.position > 5 && p.fraction < 0.95
            }
            .sorted { (progress[$0.id]?.updatedAt ?? .distantPast) > (progress[$1.id]?.updatedAt ?? .distantPast) }
    }

    var favoriteItems: [VideoItem] { videos.filter { favorites.contains($0.id) } }
    var playlistItems: [VideoItem] { playlist.compactMap { id in videos.first { $0.id == id } } }

    func toggleFavorite(_ item: VideoItem) {
        if favorites.contains(item.id) { favorites.remove(item.id) } else { favorites.insert(item.id) }
    }

    func addToPlaylist(_ item: VideoItem) {
        if !playlist.contains(item.id) { playlist.append(item.id) }
    }

    func recordProgress(id: String, position: TimeInterval, duration: TimeInterval) {
        guard duration > 0, position >= 0 else { return }
        progress[id] = WatchProgress(position: position, duration: duration, updatedAt: Date())
    }

    // MARK: - Resolving a playable URL

    /// Returns a local file URL libVLC can open. Photos assets that are
    /// not plain files (iCloud / edited) are exported to a temp file first.
    func playableURL(for item: VideoItem) async throws -> URL {
        switch item.source {
        case .file(let path):
            return Self.documentsURL.appendingPathComponent(path)
        case .photo(let assetID):
            guard let asset = assetsByID[assetID]
                    ?? PHAsset.fetchAssets(withLocalIdentifiers: [assetID], options: nil).firstObject
            else { throw LibraryError.assetMissing }
            let avAsset = try await Self.requestAVAsset(for: asset)
            if let urlAsset = avAsset as? AVURLAsset, urlAsset.url.isFileURL {
                return urlAsset.url
            }
            return try await Self.export(avAsset, name: assetID)
        }
    }

    func asset(for item: VideoItem) -> PHAsset? {
        if case .photo(let id) = item.source { return assetsByID[id] }
        return nil
    }

    private static func requestAVAsset(for asset: PHAsset) async throws -> AVAsset {
        try await withCheckedThrowingContinuation { continuation in
            let options = PHVideoRequestOptions()
            options.isNetworkAccessAllowed = true
            options.deliveryMode = .highQualityFormat
            PHImageManager.default().requestAVAsset(forVideo: asset, options: options) { avAsset, _, info in
                if let avAsset {
                    continuation.resume(returning: avAsset)
                } else {
                    let error = info?[PHImageErrorKey] as? Error ?? LibraryError.assetMissing
                    continuation.resume(throwing: error)
                }
            }
        }
    }

    private static func export(_ asset: AVAsset, name: String) async throws -> URL {
        let safeName = name.replacingOccurrences(of: "/", with: "_")
        let output = FileManager.default.temporaryDirectory
            .appendingPathComponent("evp-\(safeName).mp4")
        if FileManager.default.fileExists(atPath: output.path) { return output }
        guard let session = AVAssetExportSession(asset: asset, presetName: AVAssetExportPresetPassthrough)
                ?? AVAssetExportSession(asset: asset, presetName: AVAssetExportPresetHighestQuality)
        else { throw LibraryError.exportFailed }
        session.outputURL = output
        session.outputFileType = .mp4
        await withCheckedContinuation { (continuation: CheckedContinuation<Void, Never>) in
            session.exportAsynchronously { continuation.resume() }
        }
        guard session.status == .completed else {
            throw session.error ?? LibraryError.exportFailed
        }
        return output
    }

    // MARK: - Import

    static var documentsURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    static var importedURL: URL { documentsURL.appendingPathComponent("Imported", isDirectory: true) }

    func importFiles(_ urls: [URL]) async {
        try? FileManager.default.createDirectory(at: Self.importedURL, withIntermediateDirectories: true)
        for url in urls {
            let scoped = url.startAccessingSecurityScopedResource()
            defer { if scoped { url.stopAccessingSecurityScopedResource() } }
            var destination = Self.importedURL.appendingPathComponent(url.lastPathComponent)
            if FileManager.default.fileExists(atPath: destination.path) {
                let base = url.deletingPathExtension().lastPathComponent
                let ext = url.pathExtension
                destination = Self.importedURL.appendingPathComponent("\(base)-\(Int(Date().timeIntervalSince1970)).\(ext)")
            }
            do {
                try FileManager.default.copyItem(at: url, to: destination)
            } catch {
                errorMessage = "Could not import \(url.lastPathComponent)."
            }
        }
        await reload()
    }

    private func importedItems() -> [VideoItem] {
        let fm = FileManager.default
        let exts: Set<String> = ["mp4", "mov", "mkv", "avi", "webm", "m4v", "ts", "flv", "wmv", "mpg", "mpeg", "3gp"]
        var found: [URL] = []
        for dir in [Self.importedURL, Self.documentsURL] {
            let contents = (try? fm.contentsOfDirectory(at: dir, includingPropertiesForKeys: [.creationDateKey])) ?? []
            found.append(contentsOf: contents.filter { exts.contains($0.pathExtension.lowercased()) })
        }
        return found.map { url in
            let relative = url.path.replacingOccurrences(of: Self.documentsURL.path + "/", with: "")
            let created = (try? url.resourceValues(forKeys: [.creationDateKey]))?.creationDate
            return VideoItem(
                id: "file:\(relative)",
                title: url.deletingPathExtension().lastPathComponent,
                duration: Self.duration(ofFile: url),
                source: .file(path: relative),
                folderName: "Downloads",
                formatBadge: url.pathExtension.uppercased(),
                createdAt: created)
        }.sorted { ($0.createdAt ?? .distantPast) > ($1.createdAt ?? .distantPast) }
    }

    private static func duration(ofFile url: URL) -> TimeInterval {
        let asset = AVURLAsset(url: url)
        let seconds = CMTimeGetSeconds(asset.duration)
        return seconds.isFinite ? seconds : 0
    }

    func importedBytes() -> Int64 {
        let fm = FileManager.default
        var total: Int64 = 0
        if let enumerator = fm.enumerator(at: Self.importedURL, includingPropertiesForKeys: [.fileSizeKey]) {
            for case let url as URL in enumerator {
                total += Int64((try? url.resourceValues(forKeys: [.fileSizeKey]))?.fileSize ?? 0)
            }
        }
        return total
    }

    func clearImported() async {
        try? FileManager.default.removeItem(at: Self.importedURL)
        await reload()
    }

    func clearProgress() { progress = [:] }

    // MARK: - Helpers

    private static func title(for asset: PHAsset) -> String {
        let resources = PHAssetResource.assetResources(for: asset)
        if let name = resources.first?.originalFilename {
            return (name as NSString).deletingPathExtension
        }
        return "Video"
    }

    private static func badge(for asset: PHAsset) -> String {
        let resources = PHAssetResource.assetResources(for: asset)
        if let name = resources.first?.originalFilename {
            let ext = (name as NSString).pathExtension
            if !ext.isEmpty { return ext.uppercased() }
        }
        return "VIDEO"
    }

    private func save<T: Encodable>(_ value: T, key: String) {
        if let data = try? JSONEncoder().encode(value) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    private func load<T: Decodable>(_ type: T.Type, key: String) -> T? {
        guard let data = UserDefaults.standard.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(type, from: data)
    }
}

enum LibraryError: LocalizedError {
    case assetMissing, exportFailed
    var errorDescription: String? {
        switch self {
        case .assetMissing: return "This video could not be found in your library."
        case .exportFailed: return "This video could not be prepared for playback."
        }
    }
}

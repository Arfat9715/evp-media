import Foundation
import Photos

/// One playable video, either from the Photos library or imported into
/// the app's Documents folder (Files / document picker).
struct VideoItem: Identifiable, Hashable {
    enum Source: Hashable {
        case photo(assetID: String)
        case file(path: String) // relative to Documents
    }

    let id: String
    let title: String
    let duration: TimeInterval
    let source: Source
    let folderName: String
    let formatBadge: String
    let createdAt: Date?

    var isImported: Bool {
        if case .file = source { return true }
        return false
    }
}

struct VideoFolder: Identifiable, Hashable {
    let id: String
    let name: String
    let count: Int
    let icon: String
    let tintName: String
}

struct WatchProgress: Codable {
    var position: TimeInterval
    var duration: TimeInterval
    var updatedAt: Date
    var fraction: Double {
        duration > 0 ? min(max(position / duration, 0), 1) : 0
    }
}

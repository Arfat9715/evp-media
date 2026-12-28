import SwiftUI
import WebKit
import UniformTypeIdentifiers

/// Minimal original WKWebView shell: the whole player UI is the bundled
/// index.html (same file as the web version). This view only provides
/// file picking (Files / Photos) and inline playback.
struct WebPlayerView: UIViewRepresentable {
    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        config.preferences.javaScriptCanOpenWindowsAutomatically = false

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.isOpaque = false
        webView.backgroundColor = .black
        webView.scrollView.backgroundColor = .black
        webView.uiDelegate = context.coordinator
        context.coordinator.webView = webView

        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKUIDelegate, UIDocumentPickerDelegate {
        weak var webView: WKWebView?
        private var openPanelCompletion: (([URL]?) -> Void)?

        // <input type="file"> in the player -> native document picker,
        // so users can choose videos from Files (and iCloud Drive).
        func webView(
            _ webView: WKWebView,
            runOpenPanelWith parameters: WKOpenPanelParameters,
            initiatedByFrame frame: WKFrameInfo,
            completionHandler: @escaping ([URL]?) -> Void
        ) {
            openPanelCompletion = completionHandler
            let picker = UIDocumentPickerViewController(
                forOpeningContentTypes: [.movie, .video, .audio, .item],
                asCopy: true
            )
            picker.delegate = self
            picker.allowsMultipleSelection = parameters.allowsMultipleSelection
            webView.window?.rootViewController?.present(picker, animated: true)
        }

        func documentPicker(
            _ controller: UIDocumentPickerViewController,
            didPickDocumentsAt urls: [URL]
        ) {
            openPanelCompletion?(urls)
            openPanelCompletion = nil
        }

        func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
            openPanelCompletion?(nil)
            openPanelCompletion = nil
        }
    }
}

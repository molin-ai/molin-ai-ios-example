import SwiftUI
import WebKit

/// Renders the Molin AI chat widget in a fullscreen WKWebView.
/// The close button is handled by the widget itself (show-close attribute) — it navigates to molin://close which is intercepted by WKNavigationDelegate to go back.
struct MolinChatView: View {
    var onClose: () -> Void

    var body: some View {
        WebView(onClose: onClose)
    }
}

private struct WebView: UIViewRepresentable {
    let onClose: () -> Void

    func makeCoordinator() -> Coordinator {
        Coordinator(onClose: onClose)
    }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = context.coordinator
        webView.scrollView.bounces = false

        if let htmlURL = Bundle.main.url(forResource: "widget", withExtension: "html") {
            webView.loadFileURL(htmlURL, allowingReadAccessTo: htmlURL.deletingLastPathComponent())
        }

        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}

    // intercept molin:// URLs as native commands (e.g. molin://close)
    class Coordinator: NSObject, WKNavigationDelegate {
        let onClose: () -> Void

        init(onClose: @escaping () -> Void) {
            self.onClose = onClose
        }

        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            if navigationAction.request.url?.scheme == "molin" {
                if navigationAction.request.url?.host == "close" {
                    DispatchQueue.main.async { [weak self] in
                        self?.onClose()
                    }
                }
                decisionHandler(.cancel)
                return
            }
            decisionHandler(.allow)
        }
    }
}

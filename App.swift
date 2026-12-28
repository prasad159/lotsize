import SwiftUI
import WebKit

@main
struct LotSizeApp: App {
    var body: some Scene {
        WindowGroup {
            Page()
                .ignoresSafeArea(.container)
        }
    }
}

// Shows the bundled calculator page. It works offline and keeps its saved values.
struct Page: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let view = WKWebView()
        view.isOpaque = false
        view.backgroundColor = .systemBackground
        view.scrollView.contentInsetAdjustmentBehavior = .never
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            view.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return view
    }

    func updateUIView(_ view: WKWebView, context: Context) {}
}

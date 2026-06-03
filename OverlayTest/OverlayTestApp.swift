import SwiftUI

@main
struct OverlayTestApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .onAppear {
                    makeWindowOverlay()
                }
        }
    }

    func makeWindowOverlay() {
        DispatchQueue.main.async {
            guard let window = NSApplication.shared.windows.first else {
                return
            }

            window.isOpaque = false
            window.backgroundColor = .clear
            window.level = .floating
            window.hasShadow = true

            window.titleVisibility = .hidden
            window.titlebarAppearsTransparent = true
            window.styleMask.remove(.titled)

            window.setContentSize(NSSize(width: 380, height: 220))
            
            if let screen = NSScreen.main {

                let visibleFrame = screen.visibleFrame

                let windowSize = window.frame.size

                let margin: CGFloat = 20

                let x = visibleFrame.maxX - windowSize.width - margin

                let y = visibleFrame.maxY - windowSize.height - margin

                window.setFrameOrigin(NSPoint(x: x, y: y))

            }
            
            window.isMovableByWindowBackground = true
        }
    }
}

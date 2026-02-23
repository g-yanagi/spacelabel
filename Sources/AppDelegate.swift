import Cocoa

final class AppDelegate: NSObject, NSApplicationDelegate {
    private let overlayPanel = OverlayPanel()
    private let store = SpaceNameStore.shared

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSWorkspace.shared.notificationCenter.addObserver(
            self,
            selector: #selector(spaceDidChange),
            name: NSWorkspace.activeSpaceDidChangeNotification,
            object: nil
        )
    }

    @objc private func spaceDidChange(_ notification: Notification) {
        guard let spaceNumber = SpaceDetector.currentSpaceNumber() else {
            return
        }
        let name = store.name(for: spaceNumber)

        // Cancel previous overlay and show new one
        overlayPanel.cancelFade()
        overlayPanel.show(spaceName: name)
    }
}

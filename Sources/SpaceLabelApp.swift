import SwiftUI

@main
struct SpaceLabelApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        MenuBarExtra("SpaceLabel", systemImage: "rectangle.split.3x1") {
            SettingsView(store: SpaceNameStore.shared)
        }
        .menuBarExtraStyle(.window)
    }
}

import Cocoa
import SwiftUI

final class OverlayPanel: NSPanel {
    private var fadeWorkItem: DispatchWorkItem?

    init() {
        super.init(
            contentRect: .zero,
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: true
        )

        level = .floating
        isOpaque = false
        backgroundColor = .clear
        hasShadow = false
        ignoresMouseEvents = true
        collectionBehavior = [.canJoinAllSpaces, .stationary, .transient, .fullScreenAuxiliary]
        isReleasedWhenClosed = false
    }

    func show(spaceName: String) {
        // Cancel any pending fade
        fadeWorkItem?.cancel()
        fadeWorkItem = nil

        // Reset alpha
        alphaValue = 1.0

        // Set content
        let hostingView = NSHostingView(rootView: OverlayView(spaceName: spaceName))
        hostingView.setFrameSize(hostingView.fittingSize)
        contentView = hostingView

        // Size and center on main screen
        let contentSize = hostingView.fittingSize
        guard let screen = NSScreen.main else { return }
        let screenFrame = screen.frame
        let origin = NSPoint(
            x: screenFrame.midX - contentSize.width / 2,
            y: screenFrame.midY - contentSize.height / 2
        )
        setFrame(NSRect(origin: origin, size: contentSize), display: true)
        orderFrontRegardless()

        // Schedule fade out: wait 0.5s, then fade over 0.8s
        let workItem = DispatchWorkItem { [weak self] in
            guard let self = self else { return }
            NSAnimationContext.runAnimationGroup({ context in
                context.duration = 0.8
                context.timingFunction = CAMediaTimingFunction(name: .easeIn)
                self.animator().alphaValue = 0.0
            }, completionHandler: { [weak self] in
                self?.orderOut(nil)
            })
        }
        fadeWorkItem = workItem
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: workItem)
    }

    func cancelFade() {
        fadeWorkItem?.cancel()
        fadeWorkItem = nil
        orderOut(nil)
    }
}

//
//  FloatingPanel.swift
//  Shortcut
//

import AppKit
import SwiftUI

private enum PanelLayout {
    static let size = NSSize(width: 156, height: 40)
    static let edgeMargin: CGFloat = 8
}

final class FloatingPanelController {
    private let panel: NSPanel

    init() {
        panel = NSPanel(
            contentRect: NSRect(origin: .zero, size: PanelLayout.size),
            styleMask: [.nonactivatingPanel, .borderless, .fullSizeContentView],
            backing: .buffered,
            defer: false
        )
        panel.isFloatingPanel = true
        panel.level = .floating
        panel.collectionBehavior = [.canJoinAllSpaces, .stationary, .ignoresCycle, .fullScreenAuxiliary]
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.hasShadow = true
        panel.hidesOnDeactivate = false
        panel.becomesKeyOnlyIfNeeded = true
        panel.isMovableByWindowBackground = true

        let host = NSHostingView(rootView: ContentView())
        host.frame = NSRect(origin: .zero, size: PanelLayout.size)
        host.autoresizingMask = [.width, .height]
        panel.contentView = host
    }

    func show() {
        reposition()
        panel.orderFrontRegardless()
    }

    func reposition() {
        guard let screen = NSScreen.main else { return }
        let full = screen.frame
        let visible = screen.visibleFrame
        let dockHeight = max(0, visible.minY - full.minY)
        let centeredY = full.minY + (dockHeight - PanelLayout.size.height) / 2
        let fallbackY = visible.minY + PanelLayout.edgeMargin
        let y = dockHeight > PanelLayout.size.height ? centeredY : fallbackY

        let origin = NSPoint(
            x: full.maxX - PanelLayout.size.width - PanelLayout.edgeMargin,
            y: y
        )
        panel.setFrameOrigin(origin)
    }
}

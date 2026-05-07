//
//  FloatingPanel.swift
//  Shortcut
//

import AppKit
import Combine
import SwiftUI

private enum PanelLayout {
    static let size = NSSize(width: 204, height: 40)
    static let edgeMargin: CGFloat = 8
}

private enum PanelStorage {
    static let originKey = "FloatingPanel.origin"
}

final class FloatingPanelController: NSObject, NSWindowDelegate {
    private let panel: NSPanel
    private let state = PanelState(isLocked: true)
    private var cancellables: Set<AnyCancellable> = []

    override init() {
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

        let host = NSHostingView(rootView: ContentView().environmentObject(state))
        host.frame = NSRect(origin: .zero, size: PanelLayout.size)
        host.autoresizingMask = [.width, .height]
        panel.contentView = host

        super.init()
        panel.delegate = self
        applyLock(state.isLocked)

        state.$isLocked
            .receive(on: RunLoop.main)
            .sink { [weak self] locked in
                self?.applyLock(locked)
            }
            .store(in: &cancellables)
    }

    func show() {
        if let saved = loadSavedOrigin(), isOriginVisible(saved) {
            panel.setFrameOrigin(saved)
        } else {
            applyDefaultPosition()
        }
        panel.orderFrontRegardless()
    }

    func reposition() {
        if let saved = loadSavedOrigin(), isOriginVisible(saved) {
            panel.setFrameOrigin(saved)
        } else {
            applyDefaultPosition()
        }
    }

    func windowDidMove(_ notification: Notification) {
        saveOrigin(panel.frame.origin)
    }

    private func applyLock(_ locked: Bool) {
        panel.isMovable = !locked
        panel.isMovableByWindowBackground = !locked
    }

    private func applyDefaultPosition() {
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

    private func saveOrigin(_ origin: NSPoint) {
        let payload: [String: Double] = ["x": origin.x, "y": origin.y]
        UserDefaults.standard.set(payload, forKey: PanelStorage.originKey)
    }

    private func loadSavedOrigin() -> NSPoint? {
        guard
            let dict = UserDefaults.standard.dictionary(forKey: PanelStorage.originKey),
            let x = dict["x"] as? Double,
            let y = dict["y"] as? Double
        else { return nil }
        return NSPoint(x: x, y: y)
    }

    private func isOriginVisible(_ origin: NSPoint) -> Bool {
        let panelRect = NSRect(origin: origin, size: PanelLayout.size)
        return NSScreen.screens.contains { $0.frame.intersects(panelRect) }
    }
}

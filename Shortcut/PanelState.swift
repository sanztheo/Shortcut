//
//  PanelState.swift
//  Shortcut
//

import Combine
import Foundation

@MainActor
final class PanelState: ObservableObject {
    @Published var isLocked: Bool

    init(isLocked: Bool = true) {
        self.isLocked = isLocked
    }

    func toggleLock() {
        isLocked.toggle()
    }
}

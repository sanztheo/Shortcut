//
//  ShortcutApp.swift
//  Shortcut
//

import SwiftUI

@main
struct ShortcutApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
}

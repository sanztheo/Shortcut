//
//  ShortcutAction.swift
//  Shortcut
//

import AppKit
import ApplicationServices

enum ShortcutAction {
    static func openMissionControl() {
        let url = URL(fileURLWithPath: "/System/Applications/Mission Control.app")
        NSWorkspace.shared.open(url)
    }

    static func switchSpaceLeft() {
        runAppleScript(#"tell application "System Events" to key code 123 using control down"#)
    }

    static func switchSpaceRight() {
        runAppleScript(#"tell application "System Events" to key code 124 using control down"#)
    }

    private static func runAppleScript(_ source: String) {
        guard AccessibilityPermission.isTrusted else {
            AccessibilityPermission.requestIfNeeded()
            return
        }
        guard let script = NSAppleScript(source: source) else {
            NSLog("Shortcut: failed to compile AppleScript")
            return
        }
        var error: NSDictionary?
        script.executeAndReturnError(&error)
        if let error {
            NSLog("Shortcut: AppleScript error \(error)")
        }
    }
}

enum AccessibilityPermission {
    static var isTrusted: Bool {
        AXIsProcessTrusted()
    }

    static func requestIfNeeded() {
        let key = kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String
        let options = [key: true] as CFDictionary
        _ = AXIsProcessTrustedWithOptions(options)
    }
}

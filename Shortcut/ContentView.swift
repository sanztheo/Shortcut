//
//  ContentView.swift
//  Shortcut
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        HStack(spacing: 4) {
            ShortcutButton(
                systemImage: "arrow.left",
                help: "Bureau précédent (Ctrl + ←)",
                action: ShortcutAction.switchSpaceLeft
            )
            ShortcutButton(
                systemImage: "rectangle.3.group",
                help: "Mission Control (F3)",
                action: ShortcutAction.openMissionControl
            )
            ShortcutButton(
                systemImage: "arrow.right",
                help: "Bureau suivant (Ctrl + →)",
                action: ShortcutAction.switchSpaceRight
            )
        }
        .padding(4)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .strokeBorder(Color.white.opacity(0.12), lineWidth: 1)
                )
        )
    }
}

private struct ShortcutButton: View {
    let systemImage: String
    let help: String
    let action: () -> Void

    @State private var isHovering = false
    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.primary)
                .frame(width: 44, height: 30)
                .background(
                    RoundedRectangle(cornerRadius: 7, style: .continuous)
                        .fill(isPressed ? Color.white.opacity(0.28) : (isHovering ? Color.white.opacity(0.16) : Color.white.opacity(0.06)))
                )
        }
        .buttonStyle(.plain)
        .help(help)
        .onHover { isHovering = $0 }
        .onLongPressGesture(minimumDuration: 0, pressing: { isPressed = $0 }, perform: {})
    }
}

#Preview {
    ContentView()
        .frame(width: 156, height: 40)
        .background(Color.black)
}

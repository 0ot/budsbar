// BudsBar — application entry point
// SPDX-License-Identifier: MIT

import AppKit
import SwiftUI
import BudsCore
import BudsUI

@main
struct BudsBarApp: App {
    @StateObject private var controller = DeviceController()
    @State private var didConnect = false

    var body: some Scene {
        MenuBarExtra {
            ControlPanel(controller: controller)
                .onAppear {
                    guard !didConnect else { return }
                    didConnect = true
                    Task { await controller.connect() }
                }
        } label: {
            MenuBarLabel(state: controller.state, link: controller.linkState)
        }
        .menuBarExtraStyle(.window)
    }
}

/// The menu bar glyph: an earbud with a live battery readout.
///
/// Drawn as a template image, because the menu bar shows custom SwiftUI
/// shapes as an empty item.
struct MenuBarLabel: View {
    let state: DeviceState
    let link: LinkState

    var body: some View {
        Image(nsImage: MenuBarGlyph.image(
            filled: link == .connected,
            level: link == .connected ? state.battery.lowest : nil
        ))
        .accessibilityLabel(accessibilityLabel)
    }

    private var accessibilityLabel: String {
        switch link {
        case .connecting:
            return "BudsBar, connecting"
        case .connected:
            if let level = state.battery.lowest {
                return "BudsBar, connected, battery \(level) percent"
            }
            return "BudsBar, connected"
        default:
            return "BudsBar"
        }
    }
}

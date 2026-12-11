// BudsBar — the menu bar glyph, as an image
// SPDX-License-Identifier: MIT
//
// A menu bar item can only show an image and a title. SwiftUI views such as
// a custom `Shape` are not drawn there and leave the item blank, so the
// earbud and its battery number are rendered into a single template image
// that the system tints for light and dark menu bars.

import AppKit
import SwiftUI

public enum MenuBarGlyph {
    /// The menu bar image.
    ///
    /// - Parameters:
    ///   - filled: draw the bud solid rather than as an outline.
    ///   - level: battery percentage to show next to the bud, if known.
    @MainActor
    public static func image(filled: Bool, level: Int?) -> NSImage {
        let content = HStack(spacing: 2) {
            EarbudIcon(filled: filled, style: .black)
                .frame(width: 15, height: 15)
            if let level {
                Text("\(level)")
                    .font(.system(size: 11, weight: .medium))
                    .monospacedDigit()
                    .foregroundStyle(.black)
            }
        }
        .padding(.vertical, 1)

        let renderer = ImageRenderer(content: content)
        renderer.scale = NSScreen.main?.backingScaleFactor ?? 2
        let image = renderer.nsImage ?? NSImage(size: NSSize(width: 15, height: 15))
        image.isTemplate = true
        return image
    }
}

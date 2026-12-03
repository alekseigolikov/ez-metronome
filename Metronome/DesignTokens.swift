import AppKit
import SwiftUI

/// Shared visual constants for the fixed-size metronome interface.
///
/// Keeping dimensions, tempo limits, and colors in one namespace makes it safer
/// to tune the visual design without hunting through individual SwiftUI views.
/// Colors that differ between light and dark mode are built with
/// `Color(light:dark:)`, so the interface follows the macOS appearance setting.
enum Design {
    /// Width of the main app window content area, in points: the 376-point
    /// control column, the volume fader column, and the side padding.
    static let windowWidth: CGFloat = 462

    /// Height of the main app window content area, in points.
    static let contentHeight: CGFloat = 262

    /// Horizontal padding applied to the main control stack.
    static let bodyHorizontalPadding: CGFloat = 22

    /// Width of the volume fader column on the right side of the window.
    static let volumeColumnWidth: CGFloat = 28

    /// Gap between the main controls and the volume fader column.
    static let volumeColumnSpacing: CGFloat = 14

    /// Lowest tempo the app allows.
    static let minBPM = 30

    /// Highest tempo the app allows.
    static let maxBPM = 300

    /// Preset tempos shown in the quick-tempo row.
    static let quickTempos = [60, 80, 100, 120, 140, 160]

    /// Top color for the app body background.
    static let bodyTop = Color(light: .init(hex: 0xF5F5F5), dark: .init(hex: 0x2C2C2E))

    /// Bottom color for the app body background.
    static let bodyBottom = Color(light: .init(hex: 0xE8E8E8), dark: .init(hex: 0x1F1F21))

    /// Primary text color used outside the LCD display.
    static let primaryText = Color(light: .init(hex: 0x3A3A3C), dark: .init(hex: 0xE4E4E6))

    /// Edge color for the LCD display gradient. Dark mode uses a backlit LCD
    /// with light segments on a dark panel.
    static let lcdTopBottom = Color(light: .init(hex: 0xB8C98A), dark: .init(hex: 0x12180C))

    /// Center color for the LCD display gradient.
    static let lcdMiddle = Color(light: .init(hex: 0xC9D89A), dark: .init(hex: 0x1B2312))

    /// Color of the active seven-segment digits.
    static let lcdLive = Color(
        light: Color(red: 20 / 255, green: 35 / 255, blue: 5 / 255).opacity(0.92),
        dark: Color(hex: 0xCDE79A).opacity(0.95)
    )

    /// Faint inactive digit color used to simulate an LCD background.
    static let lcdGhost = Color(
        light: Color(red: 40 / 255, green: 55 / 255, blue: 15 / 255).opacity(0.10),
        dark: Color(hex: 0xCDE79A).opacity(0.07)
    )

    /// Color used for LCD labels and the beat dots.
    static let lcdMark = Color(
        light: Color(red: 40 / 255, green: 55 / 255, blue: 15 / 255),
        dark: Color(hex: 0xB7D282)
    )

    /// Thin highlight just below the LCD's lower edge.
    static let lcdBezelHighlight = Color(light: .white.opacity(0.60), dark: .white.opacity(0.07))

    /// Blurred inner shadow that makes the LCD look recessed.
    static let lcdInnerShadow = Color(light: .black.opacity(0.22), dark: .black.opacity(0.70))

    /// Top of the reflective gloss drawn over the LCD.
    static let lcdGloss = Color(light: .white.opacity(0.18), dark: .white.opacity(0.04))

    /// One-point shadow under the tempo digits. Not used on the backlit LCD.
    static let lcdDigitShadow = Color(light: .white.opacity(0.15), dark: .clear)

    /// Top highlight on the nudge and quick-tempo buttons.
    static let controlHighlight = Color(light: .white.opacity(0.85), dark: .white.opacity(0.14))

    /// Top highlight on a pressed nudge button.
    static let controlPressedHighlight = Color(light: .white.opacity(0.40), dark: .white.opacity(0.05))

    /// Hairline border around the nudge and quick-tempo buttons.
    static let controlHairline = Color(light: .black.opacity(0.18), dark: .black.opacity(0.55))

    /// Groove of the volume fader track.
    static let faderTrack = Color(light: .black.opacity(0.10), dark: .black.opacity(0.45))

    /// Top color for idle tempo nudge buttons.
    static let nudgeTop = Color(light: .init(hex: 0xFFFFFF), dark: .init(hex: 0x4A4A4D))

    /// Bottom color for idle tempo nudge buttons.
    static let nudgeBottom = Color(light: .init(hex: 0xE6E6E6), dark: .init(hex: 0x353538))

    /// Top color for pressed tempo nudge buttons.
    static let nudgePressedTop = Color(light: .init(hex: 0xD9D9D9), dark: .init(hex: 0x2A2A2D))

    /// Bottom color for pressed tempo nudge buttons.
    static let nudgePressedBottom = Color(light: .init(hex: 0xEBEBEB), dark: .init(hex: 0x39393C))

    /// Top color for idle quick-tempo buttons.
    static let quickTop = Color(light: .init(hex: 0xFCFCFC), dark: .init(hex: 0x454548))

    /// Bottom color for idle quick-tempo buttons.
    static let quickBottom = Color(light: .init(hex: 0xE6E6E6), dark: .init(hex: 0x343437))

    /// Top color for hovered quick-tempo buttons.
    static let quickHoverTop = Color(light: .init(hex: 0xFFFFFF), dark: .init(hex: 0x505053))

    /// Bottom color for hovered quick-tempo buttons.
    static let quickHoverBottom = Color(light: .init(hex: 0xEEEEEE), dark: .init(hex: 0x3C3C3F))

    /// Top color for the selected quick-tempo button.
    static let quickActiveTop = Color(hex: 0x4A8EDB)

    /// Bottom color for the selected quick-tempo button.
    static let quickActiveBottom = Color(hex: 0x2F6FC4)

    /// Top color for the idle Start button.
    static let startTop = Color(hex: 0x4EC96A)

    /// Bottom color for the idle Start button.
    static let startBottom = Color(hex: 0x2EA84A)

    /// Top color for the hovered Start button.
    static let startHoverTop = Color(hex: 0x5AD078)

    /// Bottom color for the hovered Start button.
    static let startHoverBottom = Color(hex: 0x34B352)

    /// Top color for the idle Stop button.
    static let stopTop = Color(hex: 0xE85A52)

    /// Bottom color for the idle Stop button.
    static let stopBottom = Color(hex: 0xC33D36)

    /// Top color for the hovered Stop button.
    static let stopHoverTop = Color(hex: 0xED665E)

    /// Bottom color for the hovered Stop button.
    static let stopHoverBottom = Color(hex: 0xCF4640)
}

/// Convenience helpers for constructing SwiftUI colors from design-token hex
/// values and light/dark pairs.
extension Color {
    /// Creates an opaque color from a `0xRRGGBB` integer.
    ///
    /// - Parameter hex: Red, green, and blue components packed into one value.
    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }

    /// Creates a color that uses `light` in light mode and `dark` in dark mode,
    /// updating automatically when the system appearance changes.
    ///
    /// - Parameters:
    ///   - light: Color for the light (Aqua) appearance.
    ///   - dark: Color for the dark (Dark Aqua) appearance.
    init(light: Color, dark: Color) {
        self.init(nsColor: NSColor(name: nil) { appearance in
            appearance.bestMatch(from: [.aqua, .darkAqua]) == .darkAqua ? NSColor(dark) : NSColor(light)
        })
    }
}

/// Convenience constructors for gradients used throughout the interface.
extension LinearGradient {
    /// Creates a top-to-bottom linear gradient.
    ///
    /// - Parameter colors: Colors to distribute along the vertical axis.
    /// - Returns: A vertical `LinearGradient`.
    static func vertical(_ colors: Color...) -> LinearGradient {
        LinearGradient(colors: colors, startPoint: .top, endPoint: .bottom)
    }
}

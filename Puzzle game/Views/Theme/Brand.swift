import SwiftUI
import UIKit

enum Brand {
    // Core palette, matched to the app icon.
    static let accent = dynamic(light: ui(158, 42, 43),  dark: ui(214, 154, 92))   // oxblood / brass
    static let ink    = dynamic(light: ui(28, 38, 56),   dark: ui(245, 234, 208))  // navy / parchment
    static let muted  = dynamic(light: ui(28, 38, 56, a: 0.55), dark: ui(245, 234, 208, a: 0.65))

    // Surfaces
    static let pageBackground    = dynamic(
        light: ui(245, 234, 208),
        dark:  ui(16, 22, 36)
    )
    static let elevatedSurface   = dynamic(
        light: ui(252, 245, 224),
        dark:  ui(26, 34, 52)
    )
    static let gridBackground    = dynamic(
        light: ui(238, 224, 190),
        dark:  ui(22, 30, 48)
    )
    static let tileBackground    = dynamic(
        light: ui(252, 245, 224),
        dark:  ui(32, 42, 64)
    )

    // Accents for game state
    static let selection     = accent
    static let foundTrail    = dynamic(light: ui(158, 42, 43, a: 0.15), dark: ui(214, 154, 92, a: 0.22))
    static let selectionTrail = dynamic(light: ui(158, 42, 43, a: 0.28), dark: ui(214, 154, 92, a: 0.38))
    static let hintRing       = dynamic(light: ui(200, 120, 40),  dark: ui(230, 180, 100))
    static let streakFlame    = dynamic(light: ui(200, 90, 40),   dark: ui(240, 150, 90))

    // Helpers
    private static func ui(_ r: Int, _ g: Int, _ b: Int, a: CGFloat = 1) -> UIColor {
        UIColor(red: CGFloat(r)/255, green: CGFloat(g)/255, blue: CGFloat(b)/255, alpha: a)
    }

    private static func dynamic(light: UIColor, dark: UIColor) -> Color {
        Color(uiColor: UIColor { trait in
            trait.userInterfaceStyle == .dark ? dark : light
        })
    }
}

import ClaudexCore
import SwiftUI

/// One place for surface, type and spacing decisions so the popover and the ring agree.
///
/// Graphite: a solid neutral surface with filled cards. Vibrancy let the wallpaper tint the
/// panel and left outlined cards barely separated from it; a solid surface reads the same on
/// every desktop. One accent hue marks identity, clear of the three severity steps.
enum Theme {
    // Surfaces: #1B1B1D panel, #252528 cards, #3A3A3E track. The panel is always dark.
    static let popover = Color(red: 27 / 255, green: 27 / 255, blue: 29 / 255)
    static let card = Color(red: 37 / 255, green: 37 / 255, blue: 40 / 255)
    static let hairline = Color.white.opacity(0.08)
    static let track = Color(red: 58 / 255, green: 58 / 255, blue: 62 / 255)
    /// The live account's outline, the accent at partial strength so it marks without shouting.
    static let liveStroke = Color.accentColor.opacity(0.55)
    /// The identity hue: alias badge and the active tag, both at low opacity. Kept distinct
    /// from severity so "which account" and "how full" never compete.
    static let accent = Color.accentColor
    /// Claude's own hue, used only by its mark.
    static let claudeMark = Color(red: 0.85, green: 0.47, blue: 0.34)

    static let primaryText = Color.primary
    static let secondaryText = Color.secondary
    static let tertiaryText = Color.secondary.opacity(0.75)

    // One radius scale, three steps by depth: container, control, bar.
    static let cardRadius: CGFloat = 8
    static let controlRadius: CGFloat = 6
    static let barRadius: CGFloat = 1.5

    static let cardPaddingH: CGFloat = 10
    static let liveStrokeWidth: CGFloat = 1
    static let cardPaddingV: CGFloat = 8
    // The bar is a reading aid under the percentage, not the headline. Thin keeps it that way:
    // the reference's 8 px at 2x competed with the number above it, so the bar is drawn at
    // half that — a rule carrying a colour rather than a block of one. The elapsed marker
    // keeps its proportion and stands 2 pt proud of the bar at each end.
    static let barHeight: CGFloat = 3
    static let barMarkerWidth: CGFloat = 2
    static let popoverWidth: CGFloat = 280

    static let transition: Animation = .easeOut(duration: 0.18)
    /// Long enough to read as a level changing rather than a value being replaced.
    static let barFill: Animation = .easeInOut(duration: 0.6)

    // Type. Numbers are tabular everywhere so percentages stop jittering between polls.
    static func percent(_ size: CGFloat) -> Font {
        .system(size: size, weight: .semibold, design: .rounded).monospacedDigit()
    }
    static let percentSize: CGFloat = 13
    static let accountName = Font.system(size: 11, weight: .semibold)
    static let alias = Font.system(size: 12, weight: .bold, design: .rounded)
    static let aliasBadgeSize: CGFloat = 24
    static let plan = Font.system(size: 9, weight: .medium)
    static let windowLabel = Font.system(size: 13, weight: .medium)
    static let subtitle = Font.system(size: 10, weight: .regular)
    static let caption = Font.system(size: 9, weight: .regular)
    static let sectionHeader = Font.system(size: 11, weight: .semibold)
    static let pill = Font.system(size: 9, weight: .medium)
    /// The organisation beside an account's name. A step under the name it qualifies.
    static let chip = Font.system(size: 8, weight: .semibold)
}

/// Severity colours. Thresholds and hues both follow Claude Usage Tracker: safe under 70,
/// moderate to 90, critical above.
extension Severity {
    var tone: Color {
        switch self {
        case .unknown: return Theme.tertiaryText
        case .calm: return .adaptiveGreen
        case .warm: return .orange
        case .hot: return Color(nsColor: .usageRed)
        }
    }

    var toneNS: NSColor {
        switch self {
        case .unknown: return NSColor.secondaryLabelColor
        case .calm: return .adaptiveGreen
        case .warm: return .systemOrange
        case .hot: return .usageRed
        }
    }
}

/// Pace colours. Six steps against severity's three, because pace is the reading that changes
/// behaviour; the extra resolution is the point.
extension Pace {
    var tone: Color {
        switch self {
        case .comfortable: return .green
        case .onTrack: return .teal
        case .warming: return .yellow
        case .pressing: return .orange
        case .critical: return .red
        case .runaway: return .purple
        }
    }

    var toneNS: NSColor {
        switch self {
        case .comfortable: return .systemGreen
        case .onTrack: return .systemTeal
        case .warming: return .systemYellow
        case .pressing: return .systemOrange
        case .critical: return .systemRed
        case .runaway: return .systemPurple
        }
    }
}

extension Color {
    /// System green is too dark to read on a light translucent surface and slightly dull on a
    /// dark one, so each appearance gets its own value.
    static let adaptiveGreen = Color(nsColor: .adaptiveGreen)
}

extension NSColor {
    /// Both sampled from the reference's own pixels: #45CD72 and #FF6058. System red and green
    /// are darker and more saturated, which is what made the same layout read as harsher here.
    static let adaptiveGreen = NSColor(name: nil) { appearance in
        appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
            ? NSColor(red: 69 / 255, green: 205 / 255, blue: 114 / 255, alpha: 1)
            : NSColor(red: 27 / 255, green: 107 / 255, blue: 52 / 255, alpha: 1)
    }

    static let usageRed = NSColor(red: 255 / 255, green: 96 / 255, blue: 88 / 255, alpha: 1)
}

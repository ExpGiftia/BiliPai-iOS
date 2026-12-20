import SwiftUI
import UIKit

enum AppearancePreset: String, CaseIterable, Identifiable {
    case liquidGlass
    case system

    var id: String { rawValue }
    var title: String {
        switch self {
        case .liquidGlass: return "液态玻璃"
        case .system: return "系统默认"
        }
    }
}

enum LiquidGlassDefaults {
    static let transparency = 0.65
    static let readability = 0.62
}

extension View {
    /// Native Liquid Glass on iOS 26+, with an ultra-thin material fallback for older systems.
    @ViewBuilder func bilipaiGlass<S: Shape>(_ enabled: Bool, in shape: S, interactive: Bool = false,
                                               transparency: Double = LiquidGlassDefaults.transparency,
                                               readability: Double = LiquidGlassDefaults.readability) -> some View {
        if enabled {
            if #available(iOS 26.0, *) {
                self
                    .glassEffect(.regular.tint(Color(uiColor: .systemBackground).opacity(1 - transparency)).interactive(interactive), in: shape)
                    .shadow(color: .black.opacity(readability * 0.22), radius: 2, x: 0, y: 1)
            } else {
                self.background(.ultraThinMaterial, in: shape)
            }
        } else {
            self
        }
    }
}

import SwiftUI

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

extension View {
    /// Native Liquid Glass on iOS 26+, with an ultra-thin material fallback for older systems.
    @ViewBuilder func bilipaiGlass<S: Shape>(_ enabled: Bool, in shape: S, interactive: Bool = false) -> some View {
        if enabled {
            if #available(iOS 26.0, *) {
                self.glassEffect(.regular.interactive(interactive), in: shape)
            } else {
                self.background(.ultraThinMaterial, in: shape)
            }
        } else {
            self
        }
    }
}

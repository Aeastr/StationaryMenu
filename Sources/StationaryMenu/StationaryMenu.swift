import SwiftUI

public extension View {
    /// Presents a menu from its original label, which stays in place and dims.
    ///
    /// Apply directly to a `Menu` or after `pickerStyle(.menu)` on a `Picker`.
    /// On platforms other than iOS and iPadOS 26 or later, this leaves the view unchanged.
    @ViewBuilder
    func stationaryMenu(_ enabled: Bool = true) -> some View {
#if os(iOS) && !targetEnvironment(macCatalyst)
        if #available(iOS 26, *), enabled {
            MenuHost(content: self)
        } else {
            self
        }
#else
        self
#endif
    }

    /// Makes the parent's rectangular bounds activate one descendant stationary menu.
    ///
    /// Apply after sizing or padding the parent. The descendant supplies the
    /// presentation anchor and highlight. Use one stationary menu per area.
    /// On platforms without stationary presentation, this leaves the view unchanged.
    @ViewBuilder
    func menuActivationArea(_ enabled: Bool = true) -> some View {
#if os(iOS) && !targetEnvironment(macCatalyst)
        if #available(iOS 26, *), enabled {
            modifier(ActivationArea())
        } else {
            self
        }
#else
        self
#endif
    }
}

#if os(iOS) && !targetEnvironment(macCatalyst)
@available(iOS 26, *)
@MainActor
final class MenuTarget {
    weak var control: MenuControl?
}

@available(iOS 26, *)
extension EnvironmentValues {
    @Entry var stationaryMenuTarget: MenuTarget? = nil
}

@available(iOS 26, *)
private struct ActivationArea: ViewModifier {
    @State private var target = MenuTarget()

    func body(content: Content) -> some View {
        content
            .environment(\.stationaryMenuTarget, target)
            .contentShape(.rect)
            .onTapGesture { target.control?.openFromParent() }
    }
}
#endif

#if os(iOS) && !targetEnvironment(macCatalyst)
import SwiftUI
import UIKit

@available(iOS 26, *)
struct MenuHost<Content: View>: UIViewRepresentable {
    let content: Content

    private func configuration(_ context: Context) -> some UIContentConfiguration {
        // Copy presentation values individually. Replacing the host's complete
        // environment can disconnect the label from its accessibility hierarchy.
        let environment = context.environment
        return UIHostingConfiguration {
            content
                .font(environment.font)
                .controlSize(environment.controlSize)
                .environment(\.locale, environment.locale)
                .environment(\.layoutDirection, environment.layoutDirection)
                .environment(\.dynamicTypeSize, environment.dynamicTypeSize)
                .environment(\.isEnabled, environment.isEnabled)
                .environment(\.lineLimit, environment.lineLimit)
                .environment(\.minimumScaleFactor, environment.minimumScaleFactor)
                .redacted(reason: environment.redactionReasons)
        }.margins(.all, 0)
    }

    func makeUIView(context: Context) -> MenuControl {
        MenuControl(content: configuration(context).makeContentView())
    }

    func updateUIView(_ control: MenuControl, context: Context) {
        control.target = context.environment.stationaryMenuTarget
        control.isEnabled = context.environment.isEnabled
        control.content.configuration = configuration(context)
    }

    static func dismantleUIView(_ control: MenuControl, coordinator: ()) {
        control.target = nil
    }

    func sizeThatFits(_ proposal: ProposedViewSize, uiView: MenuControl, context: Context) -> CGSize? {
        let ideal = uiView.content.intrinsicContentSize
        var size = proposal.replacingUnspecifiedDimensions(by: ideal)
        // An expanded tap area must not stretch the presentation source.
        if context.environment.stationaryMenuTarget != nil, ideal.width > 0 {
            size.width = min(size.width, ideal.width)
        }
        return uiView.content.sizeThatFits(size)
    }
}
#endif

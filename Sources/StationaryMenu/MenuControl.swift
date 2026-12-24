#if os(iOS) && !targetEnvironment(macCatalyst)
import UIKit

/// SwiftUI owns the label and actions. UIKit presents the menu from this control.
@available(iOS 26, *)
final class MenuControl: UIControl {
    let content: UIView & UIContentView

    weak var target: MenuTarget? {
        didSet {
            if oldValue?.control === self { oldValue?.control = nil }
            target?.control = self
        }
    }

    init(content: UIView & UIContentView) {
        self.content = content
        super.init(frame: .zero)
        addSubview(content)
        isContextMenuInteractionEnabled = true
        showsMenuAsPrimaryAction = true
        isAccessibilityElement = false
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError() }

    override func layoutSubviews() {
        super.layoutSubviews()
        content.frame = bounds
    }

    private func menuButton(in view: UIView) -> UIButton? {
        if let button = view as? UIButton, button.showsMenuAsPrimaryAction {
            return button
        }
        for child in view.subviews {
            if let button = menuButton(in: child) { return button }
        }
        return nil
    }

    override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
        guard let hit = super.hitTest(point, with: event) else { return nil }
        guard let button = menuButton(in: content), hit.isDescendant(of: button),
              isEnabled, button.isEnabled else { return hit }
        return self
    }

    override var isHighlighted: Bool {
        didSet { menuButton(in: content)?.isHighlighted = isHighlighted }
    }

    func openFromParent() {
        // Direct taps already invoke the control's primary action.
        guard window != nil, isEnabled, !isHighlighted,
              menuButton(in: content)?.isEnabled == true else { return }
        performPrimaryAction()
    }

    override func contextMenuInteraction(
        _ interaction: UIContextMenuInteraction,
        configurationForMenuAtLocation location: CGPoint
    ) -> UIContextMenuConfiguration? {
        guard isEnabled, let button = menuButton(in: content), button.isEnabled else { return nil }
        // SwiftUI populates dynamic actions when the button receives this event.
        button.sendActions(for: .menuActionTriggered)
        guard let menu = button.menu, !menu.children.isEmpty else { return nil }
        let configuration = UIContextMenuConfiguration(identifier: nil, previewProvider: nil) { _ in menu }
        configuration.preferredMenuElementOrder = button.preferredMenuElementOrder
        return configuration
    }
}
#endif

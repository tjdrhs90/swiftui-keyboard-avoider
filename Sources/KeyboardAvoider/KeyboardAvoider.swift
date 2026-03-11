import SwiftUI
import Combine

/// A ViewModifier that automatically adjusts view padding when the keyboard appears.
public struct KeyboardAvoider: ViewModifier {
    @State private var keyboardHeight: CGFloat = 0

    public init() {}

    public func body(content: Content) -> some View {
        content
            .padding(.bottom, keyboardHeight)
            .onReceive(keyboardHeightPublisher) { height in
                withAnimation(.easeOut(duration: 0.25)) {
                    keyboardHeight = height
                }
            }
    }

    private var keyboardHeightPublisher: AnyPublisher<CGFloat, Never> {
        let willShow = NotificationCenter.default
            .publisher(for: UIResponder.keyboardWillShowNotification)
            .compactMap { notification -> CGFloat? in
                (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect)?.height
            }

        let willHide = NotificationCenter.default
            .publisher(for: UIResponder.keyboardWillHideNotification)
            .map { _ in CGFloat(0) }

        return Publishers.Merge(willShow, willHide)
            .eraseToAnyPublisher()
    }
}

public extension View {
    /// Automatically adds bottom padding when the keyboard appears.
    func keyboardAvoider() -> some View {
        modifier(KeyboardAvoider())
    }
}

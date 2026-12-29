import SwiftUI

struct DeskAmbientBackground: View {
    var body: some View {
        ZStack {
            DeskTheme.background.ignoresSafeArea()

            Circle()
                .fill(DeskTheme.primary.opacity(0.14))
                .frame(width: 300, height: 300)
                .blur(radius: 115)
                .offset(x: -180, y: -110)

            Circle()
                .fill(Color.white.opacity(0.06))
                .frame(width: 280, height: 280)
                .blur(radius: 120)
                .offset(x: 210, y: 120)
        }
        .ignoresSafeArea()
    }
}

struct LiquidGlassCardModifier: ViewModifier {
    var cornerRadius: CGFloat = DeskTheme.radiusCard
    var isSelected: Bool = false
    var isDashed: Bool = false
    var accent: Color = DeskTheme.primary

    func body(content: Content) -> some View {
        let shape = RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
        content
            .glassEffect(.regular, in: shape)
            .overlay(
                Group {
                    if isSelected || isDashed {
                        shape.strokeBorder(
                            accent.opacity(isSelected ? 0.9 : 0.45),
                            style: StrokeStyle(
                                lineWidth: isSelected ? 1.5 : 1,
                                dash: isDashed ? [6, 4] : []
                            )
                        )
                    }
                }
            )
    }
}

extension View {
    /// Uses Apple's official native Liquid Glass API (iOS 26+).
    func deskGlassCard(
        cornerRadius: CGFloat = DeskTheme.radiusCard,
        isSelected: Bool = false,
        isDashed: Bool = false,
        accent: Color = DeskTheme.primary
    ) -> some View {
        modifier(
            LiquidGlassCardModifier(
                cornerRadius: cornerRadius,
                isSelected: isSelected,
                isDashed: isDashed,
                accent: accent
            )
        )
    }

    func deskGlassPill() -> some View {
        glassEffect(.regular.interactive(), in: Capsule())
    }
}

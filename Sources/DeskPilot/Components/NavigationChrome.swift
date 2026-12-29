import SwiftUI

struct LeadingNavRail: View {
    @Binding var selectedTab: MainTab

    var body: some View {
        GlassEffectContainer(spacing: 6) {
            VStack(spacing: 6) {
                ForEach(MainTab.allCases) { tab in
                    let active = selectedTab == tab
                    Button {
                        withAnimation(.spring(response: 0.28, dampingFraction: 0.82)) {
                            selectedTab = tab
                        }
                    } label: {
                        Image(systemName: tab.symbol)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(active ? DeskTheme.background : DeskTheme.textPrimary)
                            .frame(width: 40, height: 38)
                            .background(
                                active ? DeskTheme.primary : Color.clear,
                                in: RoundedRectangle(cornerRadius: 10, style: .continuous)
                            )
                            .glassEffect(
                                .regular.interactive(),
                                in: RoundedRectangle(cornerRadius: 10, style: .continuous)
                            )
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(tab.rawValue)
                }
                Spacer(minLength: 0)
            }
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 8)
        .frame(width: 56)
    }
}

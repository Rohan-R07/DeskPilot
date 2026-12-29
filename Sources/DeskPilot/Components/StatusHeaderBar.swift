import SwiftUI

struct DemoDataBadge: View {
    var text: String = "DEMO DATA"

    var body: some View {
        Text(text)
            .font(.system(size: 10, weight: .semibold, design: .monospaced))
            .tracking(0.4)
            .foregroundStyle(DeskTheme.textSecondary)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .glassEffect(.regular, in: Capsule())
    }
}

struct ConnectionBadge: View {
    let state: ConnectionState
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 5) {
                Circle()
                    .fill(state.color)
                    .frame(width: 6, height: 6)
                Text(state.rawValue)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(state.color)
            }
            .padding(.horizontal, 9)
            .padding(.vertical, 4)
            .glassEffect(.regular.interactive(), in: Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Connection status: \(state.rawValue). Tap to preview states.")
    }
}

struct StatusHeaderBar: View {
    @ObservedObject var store: DeskPilotStore

    var body: some View {
        GlassEffectContainer(spacing: 8) {
            HStack(spacing: DeskTheme.gutterSM) {
                HStack(spacing: 6) {
                    Image(systemName: "desktopcomputer")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(DeskTheme.primary)
                    Text(MockData.hostName)
                        .font(.system(size: 13, weight: .semibold, design: .monospaced))
                        .foregroundStyle(DeskTheme.textPrimary)
                        .lineLimit(1)
                }

                Spacer(minLength: 4)

                DemoDataBadge(text: "DEMO")
                ConnectionBadge(state: store.connectionState) {
                    withAnimation(.easeOut(duration: 0.15)) {
                        store.cycleConnectionDemo()
                    }
                }
            }
        }
        .padding(.horizontal, DeskTheme.gutterLG)
        .frame(height: 40)
    }
}

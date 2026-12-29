import SwiftUI

struct RemoteControlView: View {
    @State private var cursorX: Int = 1240
    @State private var cursorY: Int = 680
    @State private var lastFeedback: String = "Tap or drag to preview cursor feedback (demo only)"

    private let modifiers = ["Esc", "Tab", "Ctrl", "Alt", "Win", "Enter"]
    private let shortcuts: [(String, String)] = [
        ("Task Mgr", "chart.bar.xaxis"),
        ("Win + D", "macwindow"),
        ("Alt + Tab", "rectangle.on.rectangle"),
        ("Snip", "scissors"),
        ("Mute", "speaker.slash.fill"),
        ("Lock PC", "lock.fill"),
    ]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: DeskTheme.gutterMD) {
                HStack {
                    Text("Remote Control")
                        .font(.system(size: 20, weight: .semibold))
                    Spacer()
                    DemoDataBadge()
                }

                touchpadCard
                clickRow
                modifierRow
                mediaRow
                shortcutsCard
            }
            .padding(.horizontal, DeskTheme.gutterLG)
            .padding(.top, DeskTheme.gutterMD)
            .padding(.bottom, 88)
        }
    }

    private var touchpadCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("TOUCHPAD")
                    .font(.system(size: 11, weight: .semibold, design: .monospaced))
                    .foregroundStyle(DeskTheme.secondary)
                Spacer()
                Text("X \(cursorX)  Y \(cursorY)")
                    .font(.system(size: 11, weight: .semibold, design: .monospaced))
                    .monospacedDigit()
                    .foregroundStyle(DeskTheme.textSecondary)
            }

            HStack(spacing: 8) {
                ZStack {
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(DeskTheme.background.opacity(0.65))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .strokeBorder(DeskTheme.secondary.opacity(0.25), lineWidth: 1)
                        )
                    VStack(spacing: 6) {
                        Image(systemName: "cursorarrow.click.2")
                            .font(.system(size: 24))
                            .foregroundStyle(DeskTheme.secondary.opacity(0.75))
                        Text(lastFeedback)
                            .font(.system(size: 11))
                            .foregroundStyle(DeskTheme.textSecondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 12)
                    }
                }
                .frame(height: 170)
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { value in
                            cursorX = max(0, min(1920, 960 + Int(value.location.x * 3)))
                            cursorY = max(0, min(1080, 300 + Int(value.location.y * 3)))
                            lastFeedback = "Pointer preview (demo only)"
                        }
                )

                VStack(spacing: 8) {
                    Image(systemName: "chevron.up")
                        .font(.system(size: 11))
                        .foregroundStyle(DeskTheme.textSecondary)
                    Text("SCR")
                        .font(.system(size: 10, weight: .semibold, design: .monospaced))
                        .foregroundStyle(DeskTheme.textSecondary)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .font(.system(size: 11))
                        .foregroundStyle(DeskTheme.textSecondary)
                }
                .padding(.vertical, 12)
                .frame(width: 40, height: 170)
                .background(DeskTheme.surfaceLow, in: RoundedRectangle(cornerRadius: 10))
                .overlay(RoundedRectangle(cornerRadius: 10).strokeBorder(DeskTheme.outlineVariant, lineWidth: 1))
            }
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }

    private var clickRow: some View {
        HStack(spacing: 10) {
            Button("Left Click") {
                lastFeedback = "Left click preview (demo only)"
            }
            .buttonStyle(.plain)
            .font(.system(size: 13, weight: .semibold))
            .frame(maxWidth: .infinity, minHeight: 42)
            .deskGlassCard(cornerRadius: 10)

            Button("Right Click") {
                lastFeedback = "Right click preview (demo only)"
            }
            .buttonStyle(.plain)
            .font(.system(size: 13, weight: .semibold))
            .frame(maxWidth: .infinity, minHeight: 42)
            .deskGlassCard(cornerRadius: 10)
        }
    }

    private var modifierRow: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(modifiers, id: \.self) { key in
                    Button(key) {
                        lastFeedback = "Key \(key) preview (demo only)"
                    }
                    .buttonStyle(.plain)
                    .font(.system(size: 12, weight: .semibold, design: .monospaced))
                    .foregroundStyle(DeskTheme.textPrimary)
                    .padding(.horizontal, 14)
                    .frame(height: 36)
                    .background(DeskTheme.surfaceHigh, in: RoundedRectangle(cornerRadius: 8))
                    .overlay(RoundedRectangle(cornerRadius: 8).strokeBorder(DeskTheme.outlineVariant, lineWidth: 1))
                }
            }
        }
    }

    private var mediaRow: some View {
        HStack(spacing: 10) {
            mediaButton(symbol: "speaker.wave.1.fill", label: "Vol -")
            mediaButton(symbol: "playpause.fill", label: "Play/Pause")
            mediaButton(symbol: "speaker.wave.3.fill", label: "Vol +")
        }
    }

    private func mediaButton(symbol: String, label: String) -> some View {
        Button {
            lastFeedback = "\(label) preview (demo only)"
        } label: {
            Image(systemName: symbol)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(DeskTheme.textPrimary)
                .frame(maxWidth: .infinity, minHeight: 40)
                .background(DeskTheme.surfaceHigh, in: RoundedRectangle(cornerRadius: 8))
                .overlay(RoundedRectangle(cornerRadius: 8).strokeBorder(DeskTheme.outlineVariant, lineWidth: 1))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }

    private var shortcutsCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Custom Shortcuts")
                    .font(.system(size: 13, weight: .semibold))
                Spacer()
                Text("6 KEYS")
                    .font(.system(size: 10, weight: .semibold, design: .monospaced))
                    .foregroundStyle(DeskTheme.textSecondary)
            }

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                ForEach(shortcuts, id: \.0) { title, symbol in
                    Button {
                        lastFeedback = "\(title) preview (demo only)"
                    } label: {
                        VStack(spacing: 5) {
                            Image(systemName: symbol)
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundStyle(DeskTheme.primary)
                            Text(title)
                                .font(.system(size: 11, weight: .semibold))
                                .lineLimit(1)
                        }
                        .frame(maxWidth: .infinity, minHeight: 54)
                        .background(DeskTheme.surfaceHigh, in: RoundedRectangle(cornerRadius: 8))
                        .overlay(RoundedRectangle(cornerRadius: 8).strokeBorder(DeskTheme.outlineVariant, lineWidth: 1))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }
}

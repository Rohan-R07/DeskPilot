import SwiftUI

struct DeveloperWorkspaceView: View {
    @EnvironmentObject private var store: DeskPilotStore

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: DeskTheme.gutterMD) {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Developer Workspace")
                            .font(.system(size: 20, weight: .semibold))
                        DemoDataBadge()
                    }
                    Spacer()
                    Button {
                        store.openWidgetLibrary()
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "slider.horizontal.3")
                            Text("Customize")
                        }
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(DeskTheme.secondary)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 7)
                        .background(DeskTheme.surfaceHigh, in: RoundedRectangle(cornerRadius: 8))
                    }
                    .buttonStyle(.plain)
                }

                activeIDECard
                gitStatusCard
                buildLoadCard
                devServersCard
                terminalCard
                recentActivityCard
            }
            .padding(.horizontal, DeskTheme.gutterLG)
            .padding(.top, DeskTheme.gutterMD)
            .padding(.bottom, 88)
        }
    }

    private var activeIDECard: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Label("Active IDE", systemImage: "chevron.left.forwardslash.chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(DeskTheme.textSecondary)
                Spacer()
                Text("Focused")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(DeskTheme.success)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(DeskTheme.success.opacity(0.16), in: Capsule())
            }
            Text("VS Code 1.96")
                .font(.system(size: 16, weight: .semibold))
            Text("deskpilot-agent · TypeScript")
                .font(.system(size: 12))
                .foregroundStyle(DeskTheme.textSecondary)
            Text("src/telemetry.ts  ·  Ln 142")
                .font(.system(size: 11, design: .monospaced))
                .foregroundStyle(DeskTheme.secondary)
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }

    private var gitStatusCard: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Label("Git Status", systemImage: "arrow.triangle.branch")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(DeskTheme.textSecondary)
                Spacer()
                Text("3 modified")
                    .font(.system(size: 11, weight: .semibold, design: .monospaced))
                    .foregroundStyle(DeskTheme.warning)
            }
            HStack {
                Text("feat/liquid-glass")
                    .font(.system(size: 14, weight: .semibold, design: .monospaced))
                Spacer()
                Text("↑ 2 ahead · 0 behind")
                    .font(.system(size: 11, design: .monospaced))
                    .foregroundStyle(DeskTheme.secondary)
            }
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }

    private var buildLoadCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Label("Build & Load", systemImage: "checkmark.circle.fill")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(DeskTheme.success)
                Spacer()
                Text("Passing · 1.8s")
                    .font(.system(size: 11, weight: .semibold, design: .monospaced))
                    .foregroundStyle(DeskTheme.success)
            }
            HStack(spacing: 12) {
                statPill(label: "CPU", value: "24%", color: DeskTheme.primary)
                statPill(label: "RAM", value: "14.2 GB", color: DeskTheme.secondary)
            }
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }

    private func statPill(label: String, value: String, color: Color) -> some View {
        HStack {
            Text(label)
                .font(.system(size: 11))
                .foregroundStyle(DeskTheme.textSecondary)
            Spacer()
            Text(value)
                .font(.system(size: 13, weight: .semibold, design: .monospaced))
                .monospacedDigit()
                .foregroundStyle(color)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 7)
        .background(DeskTheme.surfaceLow, in: RoundedRectangle(cornerRadius: 8))
    }

    private var devServersCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Dev Servers")
                    .font(.system(size: 13, weight: .semibold))
                Spacer()
                Text("2 ACTIVE")
                    .font(.system(size: 10, weight: .semibold, design: .monospaced))
                    .foregroundStyle(DeskTheme.success)
            }
            ForEach(MockData.devServers) { server in
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(server.endpoint)
                            .font(.system(size: 12, weight: .semibold, design: .monospaced))
                        Text(server.label)
                            .font(.system(size: 11))
                            .foregroundStyle(DeskTheme.textSecondary)
                    }
                    Spacer()
                    Text(server.status)
                        .font(.system(size: 11, weight: .semibold, design: .monospaced))
                        .foregroundStyle(DeskTheme.success)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(DeskTheme.success.opacity(0.14), in: Capsule())
                }
            }
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }

    private var terminalCard: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Terminal Activity (Demo Output)")
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(DeskTheme.textSecondary)
            VStack(alignment: .leading, spacing: 4) {
                ForEach(MockData.terminalLines, id: \.self) { line in
                    Text(line)
                        .font(.system(size: 11, design: .monospaced))
                        .foregroundStyle(line.hasPrefix("✓") ? DeskTheme.success : DeskTheme.textPrimary)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(10)
            .background(DeskTheme.background.opacity(0.8), in: RoundedRectangle(cornerRadius: 8))
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }

    private var recentActivityCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Recent Activity")
                .font(.system(size: 13, weight: .semibold))
            ForEach(MockData.devActivity) { item in
                HStack {
                    Text(item.title)
                        .font(.system(size: 12))
                    Spacer()
                    Text(item.timeAgo)
                        .font(.system(size: 11, design: .monospaced))
                        .foregroundStyle(DeskTheme.textSecondary)
                }
            }
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }
}

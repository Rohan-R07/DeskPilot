import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var store: DeskPilotStore
    var isLandscape: Bool = false

    private var gridColumns: [GridItem] {
        if isLandscape {
            return Array(repeating: GridItem(.flexible(), spacing: 10), count: 3)
        }
        return [
            GridItem(.flexible(), spacing: 10),
            GridItem(.flexible(), spacing: 10),
        ]
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: DeskTheme.gutterMD) {
                presetRow

                if store.connectionState == .disconnected {
                    disconnectedBanner
                }

                LazyVGrid(columns: gridColumns, spacing: 10) {
                    MetricCard(
                        title: "CPU Usage",
                        value: "38%",
                        primaryMeta: "4.8 GHz",
                        secondaryMeta: "Ryzen 7 7800X3D",
                        symbol: "cpu",
                        accent: DeskTheme.primary,
                        chartValues: MockData.cpuSeries
                    )

                    MetricCard(
                        title: "GPU Usage",
                        value: "64%",
                        primaryMeta: "7.4/12 GB",
                        secondaryMeta: "RTX 4070 Ti",
                        symbol: "cube.transparent.fill",
                        accent: DeskTheme.secondary,
                        chartValues: MockData.gpuSeries
                    )

                    MetricCard(
                        title: "RAM Usage",
                        value: "61%",
                        primaryMeta: "19.4 GB",
                        secondaryMeta: "32 GB DDR5 · Cached 4.2 GB",
                        symbol: "memorychip",
                        accent: DeskTheme.primary,
                        chartValues: MockData.ramSeries,
                        chartStyle: .bar
                    )

                    thermalsCard
                    networkCard
                    storageCard
                }

                quickActionsCard
            }
            .padding(.horizontal, DeskTheme.gutterLG)
            .padding(.top, DeskTheme.gutterMD)
            .padding(.bottom, isLandscape ? 20 : 88)
        }
    }

    private var presetRow: some View {
        HStack(spacing: 8) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 6) {
                    ForEach(DashboardPreset.allCases) { preset in
                        let active = store.activePreset == preset
                        Button {
                            withAnimation(.easeOut(duration: 0.15)) {
                                store.activePreset = preset
                            }
                        } label: {
                            Text(preset.rawValue)
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundStyle(active ? DeskTheme.background : DeskTheme.textSecondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 7)
                                .background(
                                    active ? DeskTheme.primary : DeskTheme.surfaceLow,
                                    in: Capsule()
                                )
                                .overlay(
                                    Capsule().strokeBorder(
                                        active ? DeskTheme.primary.opacity(0.6) : DeskTheme.outlineVariant,
                                        lineWidth: 1
                                    )
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            Button {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) {
                    store.isEditingDashboard = true
                }
            } label: {
                HStack(spacing: 4) {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 12, weight: .semibold))
                    Text("Edit")
                        .font(.system(size: 12, weight: .semibold))
                }
                .foregroundStyle(DeskTheme.secondary)
                .padding(.horizontal, 10)
                .padding(.vertical, 7)
                .background(DeskTheme.surfaceHigh, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .strokeBorder(DeskTheme.secondary.opacity(0.35), lineWidth: 1)
                )
            }
            .buttonStyle(.plain)
        }
    }

    private var disconnectedBanner: some View {
        HStack(spacing: 8) {
            Image(systemName: "link.badge.plus")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(DeskTheme.warning)
            Text("\(MockData.hostName) disconnected. Showing cached demo telemetry.")
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(DeskTheme.textSecondary)
                .lineLimit(2)
            Spacer(minLength: 4)
            DemoDataBadge(text: "DEMO")
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(DeskTheme.warning.opacity(0.10), in: RoundedRectangle(cornerRadius: 10, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .strokeBorder(DeskTheme.warning.opacity(0.30), lineWidth: 1)
        )
    }

    private var thermalsCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 4) {
                Image(systemName: "thermometer.medium")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(DeskTheme.tertiary)
                Text("Thermals")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(DeskTheme.textSecondary)
                Spacer()
            }
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("CPU")
                        .font(.system(size: 10))
                        .foregroundStyle(DeskTheme.textSecondary)
                    Text("61°C")
                        .font(.system(size: 18, weight: .semibold, design: .monospaced))
                        .monospacedDigit()
                        .foregroundStyle(DeskTheme.success)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 2) {
                    Text("GPU")
                        .font(.system(size: 10))
                        .foregroundStyle(DeskTheme.textSecondary)
                    Text("67°C")
                        .font(.system(size: 18, weight: .semibold, design: .monospaced))
                        .monospacedDigit()
                        .foregroundStyle(DeskTheme.warning)
                }
            }
            Text("Demo sensor readout")
                .font(.system(size: 11))
                .foregroundStyle(DeskTheme.textSecondary)
        }
        .padding(DeskTheme.gutterMD)
        .frame(maxWidth: .infinity, alignment: .leading)
        .deskGlassCard()
    }

    private var networkCard: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 4) {
                Image(systemName: "network")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(DeskTheme.secondary)
                Text("Network")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(DeskTheme.textSecondary)
                Spacer()
                Text("4ms")
                    .font(.system(size: 10, weight: .semibold, design: .monospaced))
                    .foregroundStyle(DeskTheme.success)
            }
            VStack(alignment: .leading, spacing: 3) {
                Text("↓ 412 Mbps")
                    .font(.system(size: 14, weight: .semibold, design: .monospaced))
                    .monospacedDigit()
                    .foregroundStyle(DeskTheme.textPrimary)
                Text("↑ 48 Mbps")
                    .font(.system(size: 12, weight: .medium, design: .monospaced))
                    .monospacedDigit()
                    .foregroundStyle(DeskTheme.secondary)
            }
            SparklineChart(values: MockData.netSeries, color: DeskTheme.secondary, height: 24)
            Text("2.5GbE LAN")
                .font(.system(size: 11))
                .foregroundStyle(DeskTheme.textSecondary)
        }
        .padding(DeskTheme.gutterMD)
        .frame(maxWidth: .infinity, alignment: .leading)
        .deskGlassCard()
    }

    private var storageCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 4) {
                Image(systemName: "internaldrive.fill")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(DeskTheme.primary)
                Text("Storage")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(DeskTheme.textSecondary)
                Spacer()
            }
            storageRow(label: "C: OS", detail: "680 GB / 1 TB", progress: 0.68, color: DeskTheme.primary)
            storageRow(label: "D: Data", detail: "1.08 / 2 TB", progress: 0.54, color: DeskTheme.secondary)
        }
        .padding(DeskTheme.gutterMD)
        .frame(maxWidth: .infinity, alignment: .leading)
        .deskGlassCard()
    }

    private func storageRow(label: String, detail: String, progress: Double, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            HStack {
                Text(label)
                    .font(.system(size: 11, weight: .semibold))
                Spacer()
                Text(detail)
                    .font(.system(size: 10, design: .monospaced))
                    .foregroundStyle(DeskTheme.textSecondary)
                    .lineLimit(1)
            }
            ProgressView(value: progress)
                .tint(color)
        }
    }

    private var quickActionsCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Quick Actions")
                    .font(.system(size: 13, weight: .semibold))
                Spacer()
                DemoDataBadge(text: "DEMO")
            }

            HStack(spacing: 8) {
                quickTile(title: "Mute", symbol: "mic.slash.fill")
                quickTile(title: "Lock", symbol: "lock.fill")
                quickTile(title: "Media", symbol: "playpause.fill")
                quickTile(title: "Snip", symbol: "camera.viewfinder")
            }

            if let feedback = store.lastActionFeedback {
                Text(feedback)
                    .font(.system(size: 11, design: .monospaced))
                    .foregroundStyle(DeskTheme.secondary)
            }
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }

    private func quickTile(title: String, symbol: String) -> some View {
        Button {
            withAnimation(.easeOut(duration: 0.12)) {
                store.triggerDemoAction(title)
            }
        } label: {
            VStack(spacing: 5) {
                Image(systemName: symbol)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(DeskTheme.textPrimary)
                Text(title)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(DeskTheme.textSecondary)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(DeskTheme.surfaceHigh, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .strokeBorder(DeskTheme.outlineVariant, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

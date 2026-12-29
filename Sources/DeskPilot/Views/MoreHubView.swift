import SwiftUI

struct MoreHubView: View {
    @EnvironmentObject private var store: DeskPilotStore

    var body: some View {
        NavigationStack(path: $store.morePath) {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: DeskTheme.gutterMD) {
                    HStack {
                        Text("More")
                            .font(.system(size: 20, weight: .semibold))
                        Spacer()
                        DemoDataBadge()
                    }

                    ForEach(MoreDestination.allCases) { destination in
                        NavigationLink(value: destination) {
                            HStack(spacing: 12) {
                                Image(systemName: destination.symbol)
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundStyle(destination.accent)
                                    .frame(width: 42, height: 42)
                                    .background(destination.accent.opacity(0.14), in: RoundedRectangle(cornerRadius: 10))

                                VStack(alignment: .leading, spacing: 3) {
                                    Text(destination.rawValue)
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundStyle(DeskTheme.textPrimary)
                                    Text(destination.subtitle)
                                        .font(.system(size: 12))
                                        .foregroundStyle(DeskTheme.textSecondary)
                                        .lineLimit(2)
                                }

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundStyle(DeskTheme.textSecondary)
                            }
                            .padding(DeskTheme.gutterMD)
                            .deskGlassCard()
                        }
                        .buttonStyle(.plain)
                    }

                    infoCard
                }
                .padding(.horizontal, DeskTheme.gutterLG)
                .padding(.top, DeskTheme.gutterMD)
                .padding(.bottom, 88)
            }
            .background(Color.clear)
            .navigationDestination(for: MoreDestination.self) { destination in
                Group {
                    switch destination {
                    case .dsaLearning:
                        DsaLearningView()
                    case .diagnostics:
                        DiagnosticsView()
                    case .widgetLibrary:
                        WidgetLibraryView()
                    }
                }
                .background(DeskAmbientBackground())
            }
        }
    }

    private var infoCard: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("About DeskPilot")
                .font(.system(size: 13, weight: .semibold))
            Text("Phase 1 native SwiftUI foundation built from Google Stitch designs. All telemetry, builds, diagnostics, and remote controls currently use local DEMO DATA.")
                .font(.system(size: 12))
                .foregroundStyle(DeskTheme.textSecondary)
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }
}

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: DeskPilotStore

    var body: some View {
        ZStack {
            DeskAmbientBackground()

            HStack(spacing: 0) {
                LeadingNavRail(selectedTab: $store.selectedTab)

                VStack(spacing: 0) {
                    StatusHeaderBar(store: store)
                    activeContent
                }
            }
        }
    }

    @ViewBuilder
    private var activeContent: some View {
        switch store.selectedTab {
        case .dashboard:
            if store.isEditingDashboard {
                DashboardEditView(isLandscape: true)
            } else {
                DashboardView(isLandscape: true)
            }
        case .workspaces:
            WorkspaceManagerView()
        case .developer:
            DeveloperWorkspaceView()
        case .remote:
            RemoteControlView()
        case .dsa:
            DsaLearningView()
        case .diagnostics:
            DiagnosticsView()
        case .widgets:
            WidgetLibraryView()
        }
    }
}

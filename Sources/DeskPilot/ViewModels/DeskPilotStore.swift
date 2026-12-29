import Foundation
import SwiftUI

@MainActor
final class DeskPilotStore: ObservableObject {
    // Navigation & Connection (demo only)
    @Published var selectedTab: MainTab = .dashboard
    @Published var connectionState: ConnectionState = .disconnected
    @Published var morePath: [MoreDestination] = []

    // Dashboard
    @Published var activePreset: DashboardPreset = .overview
    @Published var isEditingDashboard = false
    @Published var dashboardPages: [String] = ["Page 1", "Page 2"]
    @Published var activePageIndex = 0
    @Published var editableWidgets: [DashboardWidgetConfig] = MockData.editableWidgets
    @Published var selectedWidgetID: String = "cpu"
    @Published var lastActionFeedback: String?

    // Workspaces
    @Published var workspaces: [WorkspacePage] = MockData.workspacePages
    @Published var workspaceFilter: WorkspaceFilter = .all

    // Widget Library
    @Published var selectedLibraryCategory: WidgetCategory = .all
    @Published var widgetFeedback: String?

    // DSA & Learning
    @Published var problems: [DsaProblem] = MockData.dsaProblems
    @Published var selectedProblemID: UUID?

    init() {
        selectedProblemID = problems.first?.id
    }

    var selectedWidget: DashboardWidgetConfig? {
        editableWidgets.first { $0.id == selectedWidgetID }
    }

    var filteredWorkspaces: [WorkspacePage] {
        switch workspaceFilter {
        case .all: workspaces
        case .system: workspaces.filter(\.isSystem)
        case .custom: workspaces.filter { !$0.isSystem }
        }
    }

    var filteredLibraryWidgets: [LibraryWidget] {
        if selectedLibraryCategory == .all {
            return MockData.libraryWidgets
        }
        return MockData.libraryWidgets.filter { $0.category == selectedLibraryCategory }
    }

    func cycleConnectionDemo() {
        switch connectionState {
        case .disconnected: connectionState = .reconnecting
        case .reconnecting: connectionState = .connected
        case .connected: connectionState = .disconnected
        }
    }

    func triggerDemoAction(_ label: String) {
        lastActionFeedback = "\(label) triggered (demo only)"
    }

    func addDashboardPage() {
        let next = dashboardPages.count + 1
        dashboardPages.append("Page \(next)")
        activePageIndex = dashboardPages.count - 1
    }

    func updateSelectedWidget(
        span: WidgetSpan? = nil,
        accent: WidgetAccent? = nil,
        chartStyle: WidgetChartStyle? = nil
    ) {
        guard let idx = editableWidgets.firstIndex(where: { $0.id == selectedWidgetID }) else { return }
        if let span { editableWidgets[idx].span = span }
        if let accent { editableWidgets[idx].accent = accent }
        if let chartStyle { editableWidgets[idx].chartStyle = chartStyle }
    }

    func removeWidget(id: String) {
        editableWidgets.removeAll { $0.id == id }
        if selectedWidgetID == id {
            selectedWidgetID = editableWidgets.first?.id ?? ""
        }
    }

    func createWorkspace(name: String, symbol: String) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let page = WorkspacePage(
            name: trimmed,
            description: "Custom dashboard page created locally.",
            symbol: symbol,
            widgetCount: 0,
            lastUpdated: "Just now",
            isSystem: false,
            tag: "User Page",
            linkedTab: .dashboard
        )
        workspaces.append(page)
    }

    func duplicateWorkspace(_ page: WorkspacePage) {
        let copy = WorkspacePage(
            name: "\(page.name) Copy",
            description: page.description,
            symbol: page.symbol,
            widgetCount: page.widgetCount,
            lastUpdated: "Just now",
            isSystem: false,
            tag: "User Page",
            linkedTab: page.linkedTab,
            linkedMore: page.linkedMore
        )
        workspaces.append(copy)
    }

    func setDefaultWorkspace(_ page: WorkspacePage) {
        for idx in workspaces.indices {
            workspaces[idx].isDefault = (workspaces[idx].id == page.id)
        }
    }

    func deleteCustomWorkspace(_ page: WorkspacePage) {
        guard !page.isSystem else { return }
        workspaces.removeAll { $0.id == page.id }
    }

    func addWidgetToPage(_ widget: LibraryWidget, pageName: String) {
        if let idx = workspaces.firstIndex(where: { $0.name == pageName }) {
            workspaces[idx].widgetCount += 1
            workspaces[idx].lastUpdated = "Just now"
        }
        widgetFeedback = "Added \(widget.title) to \(pageName) (demo)"
    }

    func openWidgetLibrary() {
        selectedTab = .widgets
    }

    func toggleProblemReview(_ problem: DsaProblem) {
        guard let idx = problems.firstIndex(where: { $0.id == problem.id }) else { return }
        problems[idx].needsReview.toggle()
    }
}

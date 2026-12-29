import Foundation
import SwiftUI

// MARK: - Navigation

enum MainTab: String, CaseIterable, Identifiable {
    case dashboard = "Dashboard"
    case workspaces = "Workspaces"
    case developer = "Developer"
    case remote = "Remote Control"
    case dsa = "DSA & Learning"
    case diagnostics = "Testing & Diagnostics"
    case widgets = "Widget Library"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .dashboard: "square.grid.2x2.fill"
        case .workspaces: "rectangle.stack.fill"
        case .developer: "terminal.fill"
        case .remote: "hand.point.up.left.fill"
        case .dsa: "curlybraces"
        case .diagnostics: "ladybug.fill"
        case .widgets: "plus.square.on.square"
        }
    }
}

enum MoreDestination: String, CaseIterable, Identifiable, Hashable {
    case dsaLearning = "DSA & Learning"
    case diagnostics = "Testing & Diagnostics"
    case widgetLibrary = "Widget Library"

    var id: String { rawValue }

    var subtitle: String {
        switch self {
        case .dsaLearning: "Daily goals, topic progress, revision queue & focus timer"
        case .diagnostics: "Unit & integration suites, runner load & API p95"
        case .widgetLibrary: "Browse & add widgets to dashboard pages"
        }
    }

    var symbol: String {
        switch self {
        case .dsaLearning: "curlybraces"
        case .diagnostics: "ladybug.fill"
        case .widgetLibrary: "plus.square.on.square"
        }
    }

    var accent: Color {
        switch self {
        case .dsaLearning: DeskTheme.primary
        case .diagnostics: DeskTheme.warning
        case .widgetLibrary: DeskTheme.secondary
        }
    }
}

enum ConnectionState: String, CaseIterable {
    case disconnected = "Disconnected"
    case reconnecting = "Reconnecting"
    case connected = "Connected"

    var color: Color {
        switch self {
        case .disconnected: DeskTheme.error
        case .reconnecting: DeskTheme.warning
        case .connected: DeskTheme.success
        }
    }
}

// MARK: - Dashboard

enum DashboardPreset: String, CaseIterable, Identifiable {
    case overview = "System Overview"
    case gaming = "Gaming"
    case developer = "Developer"
    case productivity = "Productivity"

    var id: String { rawValue }
}

enum WidgetSpan: String, CaseIterable, Identifiable {
    case small = "4×1"
    case medium = "6×1"
    case full = "12×1"

    var id: String { rawValue }
}

enum WidgetChartStyle: String, CaseIterable, Identifiable {
    case sparkline = "Sparkline"
    case bar = "Bar"

    var id: String { rawValue }
}

enum WidgetAccent: String, CaseIterable, Identifiable {
    case violet = "Violet"
    case cyan = "Cyan"

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .violet: DeskTheme.primary
        case .cyan: DeskTheme.secondary
        }
    }
}

struct DashboardWidgetConfig: Identifiable {
    let id: String
    var title: String
    var value: String
    var detail: String
    var span: WidgetSpan
    var accent: WidgetAccent
    var chartStyle: WidgetChartStyle
    var series: [Double]
}

// MARK: - Workspaces

enum WorkspaceFilter: String, CaseIterable, Identifiable {
    case all = "All Pages"
    case system = "System"
    case custom = "Custom"

    var id: String { rawValue }
}

struct WorkspacePage: Identifiable {
    let id: UUID
    var name: String
    var description: String
    var symbol: String
    var widgetCount: Int
    var lastUpdated: String
    var isSystem: Bool
    var tag: String
    var isDefault: Bool
    var linkedTab: MainTab?
    var linkedMore: MoreDestination?

    init(
        id: UUID = UUID(),
        name: String,
        description: String,
        symbol: String,
        widgetCount: Int,
        lastUpdated: String,
        isSystem: Bool,
        tag: String,
        isDefault: Bool = false,
        linkedTab: MainTab? = nil,
        linkedMore: MoreDestination? = nil
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.symbol = symbol
        self.widgetCount = widgetCount
        self.lastUpdated = lastUpdated
        self.isSystem = isSystem
        self.tag = tag
        self.isDefault = isDefault
        self.linkedTab = linkedTab
        self.linkedMore = linkedMore
    }
}

// MARK: - Widget Library

enum WidgetCategory: String, CaseIterable, Identifiable {
    case all = "All"
    case monitoring = "System Monitoring"
    case developer = "Developer Tools"
    case diagnostics = "Testing & Diagnostics"
    case productivity = "Productivity"
    case network = "Network & Storage"
    case actions = "Quick Actions"

    var id: String { rawValue }
}

struct LibraryWidget: Identifiable {
    let id = UUID()
    let title: String
    let size: String
    let summary: String
    let previewValue: String
    let category: WidgetCategory
    let symbol: String
    let accent: Color
}

// MARK: - Learning & Diagnostics

struct DsaProblem: Identifiable {
    let id = UUID()
    let title: String
    let topic: String
    let difficulty: String
    let pattern: String
    var needsReview: Bool
    let attempts: Int
    let timeNote: String
    let spaceNote: String
    let approach: String
}

struct TestRunEntry: Identifiable {
    let id = UUID()
    let name: String
    let detail: String
    let passed: Bool
}

struct DevServerItem: Identifiable {
    let id = UUID()
    let endpoint: String
    let label: String
    let status: String
}

struct ActivityItem: Identifiable {
    let id = UUID()
    let title: String
    let timeAgo: String
}

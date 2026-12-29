import Foundation

enum MockData {
    static let hostName = "ROHAN-PC"

    static let cpuSeries: [Double] = [28, 34, 31, 42, 39, 45, 36, 38, 41, 35, 38]
    static let gpuSeries: [Double] = [52, 58, 61, 66, 63, 70, 68, 62, 65, 63, 64]
    static let ramSeries: [Double] = [55, 56, 58, 59, 60, 61, 60, 62, 61, 61, 61]
    static let netSeries: [Double] = [180, 240, 310, 420, 390, 440, 360, 412, 380, 405, 412]

    static let editableWidgets: [DashboardWidgetConfig] = [
        DashboardWidgetConfig(
            id: "cpu",
            title: "CPU Usage",
            value: "38%",
            detail: "4.8 GHz",
            span: .medium,
            accent: .violet,
            chartStyle: .sparkline,
            series: cpuSeries
        ),
        DashboardWidgetConfig(
            id: "gpu",
            title: "GPU Usage",
            value: "64%",
            detail: "7.4 GB",
            span: .medium,
            accent: .cyan,
            chartStyle: .sparkline,
            series: gpuSeries
        ),
        DashboardWidgetConfig(
            id: "ram",
            title: "RAM",
            value: "61%",
            detail: "19.4 / 32 GB",
            span: .small,
            accent: .violet,
            chartStyle: .bar,
            series: ramSeries
        ),
        DashboardWidgetConfig(
            id: "net",
            title: "Network",
            value: "↓ 412 Mbps",
            detail: "4ms LAN",
            span: .small,
            accent: .cyan,
            chartStyle: .sparkline,
            series: netSeries
        ),
    ]

    static let workspacePages: [WorkspacePage] = [
        WorkspacePage(
            name: "System Overview",
            description: "CPU, GPU, RAM, thermals, network, and storage.",
            symbol: "square.grid.2x2.fill",
            widgetCount: 7,
            lastUpdated: "2m ago",
            isSystem: true,
            tag: "Default",
            isDefault: true,
            linkedTab: .dashboard
        ),
        WorkspacePage(
            name: "Gaming",
            description: "GPU boost clock, VRAM, frame pacing, and thermals.",
            symbol: "gamecontroller.fill",
            widgetCount: 6,
            lastUpdated: "1d ago",
            isSystem: true,
            tag: "Preset",
            linkedTab: .dashboard
        ),
        WorkspacePage(
            name: "Developer",
            description: "Active IDE, dev servers, Git branch, and builds.",
            symbol: "chevron.left.forwardslash.chevron.right",
            widgetCount: 8,
            lastUpdated: "14m ago",
            isSystem: true,
            tag: "Workspace",
            linkedTab: .developer
        ),
        WorkspacePage(
            name: "DSA & Learning",
            description: "Daily problem goals, complexity notes, and timer.",
            symbol: "curlybraces",
            widgetCount: 6,
            lastUpdated: "1h ago",
            isSystem: true,
            tag: "Workspace",
            linkedMore: .dsaLearning
        ),
        WorkspacePage(
            name: "Testing & Diagnostics",
            description: "Unit & integration suites, API p95, and errors.",
            symbol: "ladybug.fill",
            widgetCount: 6,
            lastUpdated: "35m ago",
            isSystem: true,
            tag: "Workspace",
            linkedMore: .diagnostics
        ),
        WorkspacePage(
            name: "Homelab & NAS",
            description: "Drive array health, LAN throughput, and uptime.",
            symbol: "externaldrive.connected.to.line.below",
            widgetCount: 4,
            lastUpdated: "3d ago",
            isSystem: false,
            tag: "User Page",
            linkedTab: .dashboard
        ),
    ]

    static let libraryWidgets: [LibraryWidget] = [
        LibraryWidget(
            title: "CPU Sparkline",
            size: "4×1",
            summary: "Load %, clock speed, and trend curve.",
            previewValue: "38% · 4.8GHz",
            category: .monitoring,
            symbol: "cpu",
            accent: DeskTheme.primary
        ),
        LibraryWidget(
            title: "Git Branch Card",
            size: "4×1",
            summary: "Active branch, modified files, and ahead count.",
            previewValue: "feat/glass",
            category: .developer,
            symbol: "arrow.triangle.branch",
            accent: DeskTheme.secondary
        ),
        LibraryWidget(
            title: "Suite Health",
            size: "4×1",
            summary: "Pass, fail, skipped counters and duration.",
            previewValue: "142 / 147",
            category: .diagnostics,
            symbol: "checkmark.shield.fill",
            accent: DeskTheme.success
        ),
        LibraryWidget(
            title: "Focus Timer",
            size: "3×1",
            summary: "Session countdown and daily DSA goal ring.",
            previewValue: "25:00",
            category: .productivity,
            symbol: "timer",
            accent: DeskTheme.primary
        ),
        LibraryWidget(
            title: "LAN Throughput",
            size: "3×1",
            summary: "Down/up Mbps and ping latency readout.",
            previewValue: "↓ 412 Mbps",
            category: .network,
            symbol: "arrow.up.arrow.down",
            accent: DeskTheme.secondary
        ),
        LibraryWidget(
            title: "Quick Actions",
            size: "3×1",
            summary: "Mute, Lock PC, Media, and Snip shortcuts.",
            previewValue: "4 keys",
            category: .actions,
            symbol: "bolt.fill",
            accent: DeskTheme.warning
        ),
    ]

    static let devServers: [DevServerItem] = [
        DevServerItem(endpoint: "localhost:5173", label: "Vite Frontend", status: "200 OK"),
        DevServerItem(endpoint: "localhost:8080", label: "Telemetry API", status: "Running"),
    ]

    static let terminalLines: [String] = [
        "pwsh",
        "> pnpm dev --watch",
        "✓ 142 modules ready",
        "> tsc --noEmit (0 err)",
    ]

    static let devActivity: [ActivityItem] = [
        ActivityItem(title: "Commit `4f8a2c`", timeAgo: "4m"),
        ActivityItem(title: "Vite HMR rebuild", timeAgo: "11m"),
        ActivityItem(title: "Typecheck pass", timeAgo: "19m"),
    ]

    static let dsaProblems: [DsaProblem] = [
        DsaProblem(
            title: "146. LRU Cache",
            topic: "Design",
            difficulty: "Med",
            pattern: "HashMap + DLL",
            needsReview: true,
            attempts: 2,
            timeNote: "O(1) get/put",
            spaceNote: "O(cap) DLL",
            approach: "Hash map pointing to doubly-linked list nodes for O(1) eviction."
        ),
        DsaProblem(
            title: "210. Course Schedule II",
            topic: "Graphs",
            difficulty: "Med",
            pattern: "Kahn's BFS",
            needsReview: false,
            attempts: 1,
            timeNote: "O(V + E)",
            spaceNote: "O(V + E)",
            approach: "Track in-degrees and peel zero-dependency nodes with a queue."
        ),
        DsaProblem(
            title: "4. Median of Two Sorted Arrays",
            topic: "Binary Search",
            difficulty: "Hard",
            pattern: "Partition",
            needsReview: true,
            attempts: 3,
            timeNote: "O(log min(m,n))",
            spaceNote: "O(1)",
            approach: "Binary search the partition index on the shorter sorted array."
        ),
    ]

    static let testRuns: [TestRunEntry] = [
        TestRunEntry(
            name: "telemetry.spec.ts › reconnect backoff",
            detail: "Expected 1200ms, received 1480ms",
            passed: false
        ),
        TestRunEntry(
            name: "auth.integration.ts › session token",
            detail: "38 assertions passed in 4.1s",
            passed: true
        ),
    ]
}

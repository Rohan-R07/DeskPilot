import SwiftUI

struct WorkspaceManagerView: View {
    @EnvironmentObject private var store: DeskPilotStore
    @State private var showCreateSheet = false
    @State private var actionTarget: WorkspacePage?
    @State private var newPageName = ""
    @State private var newPageSymbol = "square.grid.2x2.fill"

    private let iconOptions = [
        "square.grid.2x2.fill",
        "gamecontroller.fill",
        "terminal.fill",
        "curlybraces",
        "externaldrive.fill",
        "chart.xyaxis.line",
    ]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: DeskTheme.gutterMD) {
                headerRow
                filterRow

                if let defaultPage = store.workspaces.first(where: \.isDefault) {
                    HStack(spacing: 6) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 11))
                            .foregroundStyle(DeskTheme.warning)
                        Text("Default Startup:")
                            .font(.system(size: 11))
                            .foregroundStyle(DeskTheme.textSecondary)
                        Text(defaultPage.name)
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(DeskTheme.textPrimary)
                        Spacer()
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .deskGlassCard(cornerRadius: 10)
                }

                VStack(spacing: 10) {
                    ForEach(store.filteredWorkspaces) { page in
                        workspaceCard(page)
                    }
                }
            }
            .padding(.horizontal, DeskTheme.gutterLG)
            .padding(.top, DeskTheme.gutterMD)
            .padding(.bottom, 88)
        }
        .sheet(isPresented: $showCreateSheet) {
            createPageSheet
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
        }
        .confirmationDialog(
            actionTarget?.name ?? "Page Actions",
            isPresented: Binding(
                get: { actionTarget != nil },
                set: { if !$0 { actionTarget = nil } }
            ),
            titleVisibility: .visible
        ) {
            if let page = actionTarget {
                Button("Edit Layout") {
                    store.selectedTab = .dashboard
                    store.isEditingDashboard = true
                }
                Button("Duplicate") {
                    store.duplicateWorkspace(page)
                }
                Button("Set Default") {
                    store.setDefaultWorkspace(page)
                }
                if !page.isSystem {
                    Button("Delete Custom Page", role: .destructive) {
                        store.deleteCustomWorkspace(page)
                    }
                }
            }
            Button("Cancel", role: .cancel) {}
        }
    }

    private var headerRow: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Workspace Manager")
                    .font(.system(size: 20, weight: .semibold))
                Text("\(store.workspaces.count) PAGES · DEMO")
                    .font(.system(size: 10, weight: .semibold, design: .monospaced))
                    .foregroundStyle(DeskTheme.textSecondary)
            }
            Spacer()
            Button {
                store.openWidgetLibrary()
            } label: {
                Image(systemName: "plus.square.on.square")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(DeskTheme.secondary)
                    .frame(width: 36, height: 36)
                    .background(DeskTheme.surfaceHigh, in: RoundedRectangle(cornerRadius: 8))
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Widget Library")

            Button {
                newPageName = ""
                showCreateSheet = true
            } label: {
                HStack(spacing: 4) {
                    Image(systemName: "plus")
                        .font(.system(size: 12, weight: .bold))
                    Text("New")
                        .font(.system(size: 12, weight: .semibold))
                }
                .foregroundStyle(DeskTheme.background)
                .padding(.horizontal, 12)
                .frame(height: 36)
                .background(DeskTheme.primary, in: RoundedRectangle(cornerRadius: 8))
            }
            .buttonStyle(.plain)
        }
    }

    private var filterRow: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 6) {
                ForEach(WorkspaceFilter.allCases) { filter in
                    let active = store.workspaceFilter == filter
                    let count: Int = {
                        switch filter {
                        case .all: store.workspaces.count
                        case .system: store.workspaces.filter(\.isSystem).count
                        case .custom: store.workspaces.filter { !$0.isSystem }.count
                        }
                    }()
                    Button {
                        withAnimation(.easeOut(duration: 0.15)) {
                            store.workspaceFilter = filter
                        }
                    } label: {
                        Text("\(filter.rawValue) (\(count))")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(active ? DeskTheme.background : DeskTheme.textSecondary)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(active ? DeskTheme.primary : DeskTheme.surfaceLow, in: Capsule())
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func workspaceCard(_ page: WorkspacePage) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top, spacing: 10) {
                Image(systemName: page.symbol)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(page.isSystem ? DeskTheme.primary : DeskTheme.secondary)
                    .frame(width: 36, height: 36)
                    .background(DeskTheme.surfaceHigh, in: RoundedRectangle(cornerRadius: 8))

                VStack(alignment: .leading, spacing: 3) {
                    HStack(spacing: 6) {
                        Text(page.name)
                            .font(.system(size: 14, weight: .semibold))
                        if page.isDefault {
                            Text("Default")
                                .font(.system(size: 10, weight: .semibold))
                                .foregroundStyle(DeskTheme.warning)
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(DeskTheme.warning.opacity(0.16), in: Capsule())
                        }
                    }
                    Text(page.description)
                        .font(.system(size: 12))
                        .foregroundStyle(DeskTheme.textSecondary)
                        .lineLimit(2)
                }

                Spacer(minLength: 4)

                Button {
                    actionTarget = page
                } label: {
                    Image(systemName: "ellipsis")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(DeskTheme.textSecondary)
                        .frame(width: 32, height: 32)
                }
                .buttonStyle(.plain)
            }

            HStack {
                Text("\(page.widgetCount) widgets · \(page.lastUpdated)")
                    .font(.system(size: 11, design: .monospaced))
                    .foregroundStyle(DeskTheme.textSecondary)
                Spacer()
                Button {
                    openPage(page)
                } label: {
                    Text(page.linkedTab == .dashboard ? "Edit" : "Open")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(DeskTheme.secondary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 5)
                        .background(DeskTheme.secondary.opacity(0.12), in: Capsule())
                }
                .buttonStyle(.plain)
            }
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }

    private func openPage(_ page: WorkspacePage) {
        if let more = page.linkedMore {
            switch more {
            case .dsaLearning: store.selectedTab = .dsa
            case .diagnostics: store.selectedTab = .diagnostics
            case .widgetLibrary: store.selectedTab = .widgets
            }
        } else if let tab = page.linkedTab {
            store.selectedTab = tab
            if tab == .dashboard {
                store.isEditingDashboard = (page.tag != "Default" && page.name == "System Overview") ? false : true
            }
        }
    }

    private var createPageSheet: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Create Dashboard Page")
                .font(.headline)

            TextField("Page Name", text: $newPageName)
                .textFieldStyle(.roundedBorder)

            VStack(alignment: .leading, spacing: 8) {
                Text("Select Icon")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(DeskTheme.textSecondary)
                HStack(spacing: 8) {
                    ForEach(iconOptions, id: \.self) { symbol in
                        Button {
                            newPageSymbol = symbol
                        } label: {
                            Image(systemName: symbol)
                                .font(.system(size: 16))
                                .foregroundStyle(newPageSymbol == symbol ? DeskTheme.background : DeskTheme.textPrimary)
                                .frame(width: 40, height: 40)
                                .background(newPageSymbol == symbol ? DeskTheme.primary : DeskTheme.surfaceHigh, in: RoundedRectangle(cornerRadius: 8))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            Spacer()

            HStack(spacing: 10) {
                Button("Cancel") { showCreateSheet = false }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(DeskTheme.surfaceHigh, in: RoundedRectangle(cornerRadius: 8))
                    .foregroundStyle(DeskTheme.textPrimary)

                Button("Create") {
                    store.createWorkspace(name: newPageName, symbol: newPageSymbol)
                    showCreateSheet = false
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(DeskTheme.primary, in: RoundedRectangle(cornerRadius: 8))
                .foregroundStyle(DeskTheme.background)
            }
            .font(.system(size: 13, weight: .semibold))
        }
        .padding(20)
        .background(DeskTheme.surfaceLow)
    }
}

import SwiftUI

struct WidgetLibraryView: View {
    @EnvironmentObject private var store: DeskPilotStore
    @State private var widgetToAdd: LibraryWidget?

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: DeskTheme.gutterMD) {
                HStack {
                    DemoDataBadge()
                    Spacer()
                    Button("Open Editor") {
                        store.selectedTab = .dashboard
                        store.isEditingDashboard = true
                    }
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(DeskTheme.secondary)
                }

                categoryChips

                if let feedback = store.widgetFeedback {
                    Text(feedback)
                        .font(.system(size: 11, design: .monospaced))
                        .foregroundStyle(DeskTheme.success)
                }

                VStack(spacing: 10) {
                    ForEach(store.filteredLibraryWidgets) { widget in
                        widgetCard(widget)
                    }
                }
            }
            .padding(.horizontal, DeskTheme.gutterLG)
            .padding(.top, DeskTheme.gutterMD)
            .padding(.bottom, 88)
        }
        .navigationTitle("Widget Library")
        .navigationBarTitleDisplayMode(.inline)
        .confirmationDialog(
            "Add \(widgetToAdd?.title ?? "Widget") to Page",
            isPresented: Binding(
                get: { widgetToAdd != nil },
                set: { if !$0 { widgetToAdd = nil } }
            ),
            titleVisibility: .visible
        ) {
            if let widget = widgetToAdd {
                ForEach(store.workspaces.prefix(4)) { page in
                    Button(page.name) {
                        store.addWidgetToPage(widget, pageName: page.name)
                    }
                }
            }
            Button("Cancel", role: .cancel) {}
        }
    }

    private var categoryChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 6) {
                ForEach(WidgetCategory.allCases) { category in
                    let active = store.selectedLibraryCategory == category
                    Button {
                        withAnimation(.easeOut(duration: 0.15)) {
                            store.selectedLibraryCategory = category
                        }
                    } label: {
                        Text(category.rawValue)
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(active ? DeskTheme.background : DeskTheme.textSecondary)
                            .padding(.horizontal, 11)
                            .padding(.vertical, 6)
                            .background(active ? DeskTheme.primary : DeskTheme.surfaceLow, in: Capsule())
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func widgetCard(_ widget: LibraryWidget) -> some View {
        HStack(spacing: 12) {
            Image(systemName: widget.symbol)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(widget.accent)
                .frame(width: 42, height: 42)
                .background(widget.accent.opacity(0.14), in: RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 6) {
                    Text(widget.title)
                        .font(.system(size: 14, weight: .semibold))
                    Text(widget.size)
                        .font(.system(size: 10, weight: .semibold, design: .monospaced))
                        .foregroundStyle(DeskTheme.textSecondary)
                }
                Text(widget.summary)
                    .font(.system(size: 11))
                    .foregroundStyle(DeskTheme.textSecondary)
                    .lineLimit(2)
                Text(widget.previewValue)
                    .font(.system(size: 11, weight: .semibold, design: .monospaced))
                    .foregroundStyle(widget.accent)
            }

            Spacer(minLength: 4)

            Button("+ Add") {
                widgetToAdd = widget
            }
            .buttonStyle(.plain)
            .font(.system(size: 12, weight: .semibold))
            .foregroundStyle(DeskTheme.background)
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .background(DeskTheme.secondary, in: Capsule())
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }
}

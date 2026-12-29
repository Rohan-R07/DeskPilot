import SwiftUI

struct DashboardEditView: View {
    @EnvironmentObject private var store: DeskPilotStore
    var isLandscape: Bool = false
    @State private var showInspectorSheet = false

    private var gridColumns: [GridItem] {
        [
            GridItem(.flexible(), spacing: 10),
            GridItem(.flexible(), spacing: 10),
        ]
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: DeskTheme.gutterMD) {
                headerBar
                pageStrip

                LazyVGrid(columns: gridColumns, spacing: 10) {
                    ForEach(store.editableWidgets) { widget in
                        editableCard(widget)
                    }

                    Button {
                        store.openWidgetLibrary()
                    } label: {
                        VStack(spacing: 6) {
                            Image(systemName: "plus.circle")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundStyle(DeskTheme.secondary)
                            Text("Add Widget")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundStyle(DeskTheme.secondary)
                        }
                        .frame(maxWidth: .infinity, minHeight: 110)
                        .deskGlassCard(isDashed: true, accent: DeskTheme.secondary)
                    }
                    .buttonStyle(.plain)
                }

                if store.selectedWidget != nil {
                    inlineInspectorPreview
                }
            }
            .padding(.horizontal, DeskTheme.gutterLG)
            .padding(.top, DeskTheme.gutterMD)
            .padding(.bottom, isLandscape ? 20 : 88)
        }
        .sheet(isPresented: $showInspectorSheet) {
            inspectorSheet
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
        }
    }

    private var headerBar: some View {
        HStack(spacing: 8) {
            HStack(spacing: 5) {
                Image(systemName: "square.grid.2x2")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(DeskTheme.primary)
                Text("Edit Mode")
                    .font(.system(size: 15, weight: .semibold))
                Text("12×2")
                    .font(.system(size: 10, weight: .semibold, design: .monospaced))
                    .foregroundStyle(DeskTheme.textSecondary)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(DeskTheme.surfaceHighest, in: Capsule())
            }

            Spacer()

            Button {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) {
                    store.isEditingDashboard = false
                }
            } label: {
                HStack(spacing: 4) {
                    Image(systemName: "checkmark")
                        .font(.system(size: 12, weight: .bold))
                    Text("Done Editing")
                        .font(.system(size: 12, weight: .semibold))
                }
                .foregroundStyle(DeskTheme.background)
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(DeskTheme.primary, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            }
            .buttonStyle(.plain)
        }
    }

    private var pageStrip: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 6) {
                ForEach(store.dashboardPages.indices, id: \.self) { index in
                    let active = index == store.activePageIndex
                    Button {
                        store.activePageIndex = index
                    } label: {
                        Text(store.dashboardPages[index])
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(active ? DeskTheme.textPrimary : DeskTheme.textSecondary)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(
                                active ? DeskTheme.surfaceHighest : DeskTheme.surfaceLow,
                                in: Capsule()
                            )
                    }
                    .buttonStyle(.plain)
                }

                Button {
                    store.addDashboardPage()
                } label: {
                    Text("+ Page")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(DeskTheme.secondary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(DeskTheme.secondary.opacity(0.12), in: Capsule())
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func editableCard(_ widget: DashboardWidgetConfig) -> some View {
        let isSelected = widget.id == store.selectedWidgetID
        return Button {
            withAnimation(.easeOut(duration: 0.15)) {
                store.selectedWidgetID = widget.id
            }
        } label: {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 4) {
                    Image(systemName: "line.3.horizontal")
                        .font(.system(size: 10))
                        .foregroundStyle(DeskTheme.textSecondary)
                    Text(widget.title)
                        .font(.system(size: 12, weight: .semibold))
                        .lineLimit(1)
                    Spacer()
                    Button {
                        withAnimation(.easeOut(duration: 0.15)) {
                            store.removeWidget(id: widget.id)
                        }
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundStyle(DeskTheme.textSecondary)
                            .padding(4)
                    }
                    .buttonStyle(.plain)
                }

                Text(widget.value)
                    .font(.system(size: 18, weight: .semibold, design: .monospaced))
                    .monospacedDigit()
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)

                SparklineChart(
                    values: widget.series,
                    color: widget.accent.color,
                    style: widget.chartStyle,
                    height: 28
                )

                HStack {
                    Text(isSelected ? "Selected" : "Tap to configure")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(isSelected ? widget.accent.color : DeskTheme.textSecondary)
                    Spacer()
                    Text(widget.span.rawValue)
                        .font(.system(size: 10, weight: .semibold, design: .monospaced))
                        .foregroundStyle(DeskTheme.secondary)
                }
            }
            .padding(10)
            .deskGlassCard(isSelected: isSelected, isDashed: true, accent: widget.accent.color)
        }
        .buttonStyle(.plain)
    }

    private var inlineInspectorPreview: some View {
        Button {
            showInspectorSheet = true
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Inspector · \(store.selectedWidget?.title ?? "")")
                        .font(.system(size: 13, weight: .semibold))
                    Text("Size, accent color, chart style & preset")
                        .font(.system(size: 11))
                        .foregroundStyle(DeskTheme.textSecondary)
                }
                Spacer()
                Text("Configure")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(DeskTheme.primary)
            }
            .padding(DeskTheme.gutterMD)
            .deskGlassCard()
        }
        .buttonStyle(.plain)
    }

    private var inspectorSheet: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(store.selectedWidget?.title ?? "Widget Inspector")
                    .font(.headline)
                Spacer()
                DemoDataBadge(text: "LOCAL ONLY")
            }

            if let widget = store.selectedWidget {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Widget Size")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(DeskTheme.textSecondary)
                    HStack(spacing: 8) {
                        ForEach(WidgetSpan.allCases) { span in
                            Button(span.rawValue) {
                                store.updateSelectedWidget(span: span)
                            }
                            .font(.system(size: 12, weight: .semibold, design: .monospaced))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(widget.span == span ? DeskTheme.primary : DeskTheme.surfaceHigh, in: RoundedRectangle(cornerRadius: 8))
                            .foregroundStyle(widget.span == span ? DeskTheme.background : DeskTheme.textPrimary)
                        }
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("Accent & Chart")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(DeskTheme.textSecondary)
                    HStack(spacing: 8) {
                        ForEach(WidgetAccent.allCases) { accent in
                            Button(accent.rawValue) {
                                store.updateSelectedWidget(accent: accent)
                            }
                            .font(.system(size: 12, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(widget.accent == accent ? accent.color : DeskTheme.surfaceHigh, in: RoundedRectangle(cornerRadius: 8))
                            .foregroundStyle(widget.accent == accent ? DeskTheme.background : DeskTheme.textPrimary)
                        }
                    }
                    HStack(spacing: 8) {
                        ForEach(WidgetChartStyle.allCases) { style in
                            Button(style.rawValue) {
                                store.updateSelectedWidget(chartStyle: style)
                            }
                            .font(.system(size: 12, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(widget.chartStyle == style ? DeskTheme.secondary : DeskTheme.surfaceHigh, in: RoundedRectangle(cornerRadius: 8))
                            .foregroundStyle(widget.chartStyle == style ? DeskTheme.background : DeskTheme.textPrimary)
                        }
                    }
                }
            }

            Spacer()
        }
        .padding(20)
        .background(DeskTheme.surfaceLow)
    }
}

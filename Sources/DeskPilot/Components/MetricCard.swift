import SwiftUI
import Charts

struct TelemetryPoint: Identifiable {
    let id: Int
    let value: Double
}

struct SparklineChart: View {
    let values: [Double]
    var color: Color = DeskTheme.primary
    var style: WidgetChartStyle = .sparkline
    var height: CGFloat = 46

    private var points: [TelemetryPoint] {
        values.enumerated().map { TelemetryPoint(id: $0.offset, value: $0.element) }
    }

    var body: some View {
        Chart(points) { pt in
            switch style {
            case .sparkline:
                AreaMark(
                    x: .value("Index", pt.id),
                    y: .value("Value", pt.value)
                )
                .interpolationMethod(.catmullRom)
                .foregroundStyle(
                    LinearGradient(
                        colors: [color.opacity(0.32), color.opacity(0.0)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )

                LineMark(
                    x: .value("Index", pt.id),
                    y: .value("Value", pt.value)
                )
                .interpolationMethod(.catmullRom)
                .lineStyle(StrokeStyle(lineWidth: 2, lineCap: .round))
                .foregroundStyle(color)

            case .bar:
                BarMark(
                    x: .value("Index", pt.id),
                    y: .value("Value", pt.value)
                )
                .foregroundStyle(color.opacity(0.85))
                .cornerRadius(2)
            }
        }
        .chartXAxis(.hidden)
        .chartYAxis(.hidden)
        .frame(height: height)
    }
}

struct MetricCard: View {
    let title: String
    let value: String
    let primaryMeta: String
    let secondaryMeta: String
    let symbol: String
    var accent: Color = DeskTheme.primary
    var chartValues: [Double]? = nil
    var chartStyle: WidgetChartStyle = .sparkline

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 4) {
                Image(systemName: symbol)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(accent)
                Text(title)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(DeskTheme.textSecondary)
                    .lineLimit(1)
                Spacer(minLength: 2)
                Text(primaryMeta)
                    .font(.system(size: 10, weight: .medium, design: .monospaced))
                    .monospacedDigit()
                    .foregroundStyle(accent)
                    .lineLimit(1)
            }

            Text(value)
                .font(.system(size: 22, weight: .semibold, design: .monospaced))
                .monospacedDigit()
                .foregroundStyle(DeskTheme.textPrimary)
                .minimumScaleFactor(0.75)
                .lineLimit(1)

            if let chartValues {
                SparklineChart(
                    values: chartValues,
                    color: accent,
                    style: chartStyle,
                    height: 36
                )
            }

            Text(secondaryMeta)
                .font(.system(size: 11, weight: .regular))
                .foregroundStyle(DeskTheme.textSecondary)
                .lineLimit(1)
        }
        .padding(DeskTheme.gutterMD)
        .frame(maxWidth: .infinity, alignment: .leading)
        .deskGlassCard()
    }
}

import SwiftUI

struct DiagnosticsView: View {
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: DeskTheme.gutterMD) {
                HStack {
                    HStack(spacing: 8) {
                        Text("Health 98.4%")
                            .font(.system(size: 13, weight: .semibold, design: .monospaced))
                            .foregroundStyle(DeskTheme.success)
                        Text("14.2s")
                            .font(.system(size: 12, design: .monospaced))
                            .foregroundStyle(DeskTheme.textSecondary)
                    }
                    Spacer()
                    DemoDataBadge()
                }
                .padding(DeskTheme.gutterMD)
                .deskGlassCard()

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                    suiteCard(title: "Unit Tests", meta: "147 total", pass: "142", fail: "2", skip: "3")
                    suiteCard(title: "Integration", meta: "100% pass", pass: "38", fail: "0", skip: "1")
                }

                HStack(spacing: 10) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Runner Load")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(DeskTheme.textSecondary)
                        Text("4 workers")
                            .font(.system(size: 14, weight: .semibold))
                        Text("Peak CPU 72%\nPeak RAM 6.8 GB")
                            .font(.system(size: 11, design: .monospaced))
                            .foregroundStyle(DeskTheme.primary)
                    }
                    .padding(DeskTheme.gutterMD)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .deskGlassCard()

                    VStack(alignment: .leading, spacing: 6) {
                        Text("API Response Time")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(DeskTheme.textSecondary)
                        Text("p95 42 ms")
                            .font(.system(size: 14, weight: .semibold, design: .monospaced))
                            .foregroundStyle(DeskTheme.secondary)
                        Text("/api/metrics  18ms\n/api/auth     42ms")
                            .font(.system(size: 11, design: .monospaced))
                            .foregroundStyle(DeskTheme.textPrimary)
                    }
                    .padding(DeskTheme.gutterMD)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .deskGlassCard()
                }

                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("Recent Runs & Error Summary")
                            .font(.system(size: 13, weight: .semibold))
                        Spacer()
                        Text("2 FAILURES")
                            .font(.system(size: 10, weight: .semibold, design: .monospaced))
                            .foregroundStyle(DeskTheme.error)
                    }

                    ForEach(MockData.testRuns) { run in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(run.name)
                                    .font(.system(size: 12, weight: .semibold, design: .monospaced))
                                    .lineLimit(2)
                                Spacer()
                                Text(run.passed ? "PASS" : "FAIL")
                                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                                    .foregroundStyle(run.passed ? DeskTheme.success : DeskTheme.error)
                                    .padding(.horizontal, 7)
                                    .padding(.vertical, 2)
                                    .background((run.passed ? DeskTheme.success : DeskTheme.error).opacity(0.14), in: Capsule())
                            }
                            Text(run.detail)
                                .font(.system(size: 11))
                                .foregroundStyle(DeskTheme.textSecondary)
                        }
                        .padding(10)
                        .background(DeskTheme.surfaceLow, in: RoundedRectangle(cornerRadius: 8))
                    }
                }
                .padding(DeskTheme.gutterMD)
                .deskGlassCard()
            }
            .padding(.horizontal, DeskTheme.gutterLG)
            .padding(.top, DeskTheme.gutterMD)
            .padding(.bottom, 88)
        }
        .navigationTitle("Testing & Diagnostics")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func suiteCard(title: String, meta: String, pass: String, fail: String, skip: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(DeskTheme.textSecondary)
            Text(meta)
                .font(.system(size: 11, design: .monospaced))
                .foregroundStyle(DeskTheme.textPrimary)
            HStack(spacing: 8) {
                Text("\(pass) P").foregroundStyle(DeskTheme.success)
                Text("\(fail) F").foregroundStyle(fail == "0" ? DeskTheme.textSecondary : DeskTheme.error)
                Text("\(skip) S").foregroundStyle(DeskTheme.warning)
            }
            .font(.system(size: 12, weight: .semibold, design: .monospaced))
            .monospacedDigit()
        }
        .padding(DeskTheme.gutterMD)
        .frame(maxWidth: .infinity, alignment: .leading)
        .deskGlassCard()
    }
}

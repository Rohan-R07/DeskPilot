import SwiftUI
import Combine

struct DsaLearningView: View {
    @EnvironmentObject private var store: DeskPilotStore
    @State private var remainingSeconds = 24 * 60 + 18
    @State private var isTimerRunning = false

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private var timerText: String {
        String(format: "%02d:%02d", remainingSeconds / 60, remainingSeconds % 60)
    }

    private var dueCount: Int {
        store.problems.filter(\.needsReview).count
    }

    private var selectedProblem: DsaProblem? {
        store.problems.first { $0.id == store.selectedProblemID } ?? store.problems.first
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: DeskTheme.gutterMD) {
                HStack {
                    DemoDataBadge()
                    Spacer()
                    Button {
                        isTimerRunning.toggle()
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "timer")
                            Text(timerText)
                                .monospacedDigit()
                            Text(isTimerRunning ? "Pause" : "Start")
                                .foregroundStyle(DeskTheme.secondary)
                        }
                        .font(.system(size: 12, weight: .semibold, design: .monospaced))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .deskGlassPill()
                    }
                    .buttonStyle(.plain)
                }

                HStack(spacing: 10) {
                    goalCard
                    difficultyCard
                }

                topicProgressCard
                revisionQueueCard

                if let problem = selectedProblem {
                    problemDetailCard(problem)
                }
            }
            .padding(.horizontal, DeskTheme.gutterLG)
            .padding(.top, DeskTheme.gutterMD)
            .padding(.bottom, 88)
        }
        .navigationTitle("DSA & Learning")
        .navigationBarTitleDisplayMode(.inline)
        .onReceive(timer) { _ in
            guard isTimerRunning, remainingSeconds > 0 else { return }
            remainingSeconds -= 1
        }
    }

    private var goalCard: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Daily Goal")
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(DeskTheme.textSecondary)
            Text("80%")
                .font(.system(size: 24, weight: .semibold, design: .monospaced))
                .foregroundStyle(DeskTheme.secondary)
            Text("4 / 5 solved today")
                .font(.system(size: 11))
                .foregroundStyle(DeskTheme.textSecondary)
            ProgressView(value: 0.8)
                .tint(DeskTheme.secondary)
        }
        .padding(DeskTheme.gutterMD)
        .frame(maxWidth: .infinity, alignment: .leading)
        .deskGlassCard()
    }

    private var difficultyCard: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text("Difficulty Mix")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(DeskTheme.textSecondary)
                Spacer()
            }
            Text("49 Total")
                .font(.system(size: 16, weight: .semibold, design: .monospaced))
            HStack(spacing: 8) {
                diffPill("18 E", DeskTheme.success)
                diffPill("24 M", DeskTheme.warning)
                diffPill("7 H", DeskTheme.error)
            }
        }
        .padding(DeskTheme.gutterMD)
        .frame(maxWidth: .infinity, alignment: .leading)
        .deskGlassCard()
    }

    private func diffPill(_ label: String, _ color: Color) -> some View {
        Text(label)
            .font(.system(size: 10, weight: .semibold, design: .monospaced))
            .foregroundStyle(color)
            .padding(.horizontal, 6)
            .padding(.vertical, 3)
            .background(color.opacity(0.14), in: Capsule())
    }

    private var topicProgressCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Topic Progress")
                .font(.system(size: 13, weight: .semibold))
            topicRow(title: "Trees & Graphs", detail: "14 / 20", progress: 0.70, color: DeskTheme.primary)
            topicRow(title: "Dynamic Prog.", detail: "9 / 18", progress: 0.50, color: DeskTheme.secondary)
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }

    private func topicRow(title: String, detail: String, progress: Double, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(title)
                    .font(.system(size: 12, weight: .medium))
                Spacer()
                Text(detail)
                    .font(.system(size: 11, design: .monospaced))
                    .foregroundStyle(DeskTheme.textSecondary)
            }
            ProgressView(value: progress)
                .tint(color)
        }
    }

    private var revisionQueueCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Recent & Revision Queue")
                    .font(.system(size: 13, weight: .semibold))
                Spacer()
                Text("\(dueCount) DUE")
                    .font(.system(size: 10, weight: .semibold, design: .monospaced))
                    .foregroundStyle(DeskTheme.warning)
            }

            ForEach(store.problems) { problem in
                Button {
                    store.selectedProblemID = problem.id
                } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(problem.title)
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundStyle(DeskTheme.textPrimary)
                            Text("\(problem.topic) · \(problem.difficulty) · \(problem.pattern)")
                                .font(.system(size: 11))
                                .foregroundStyle(DeskTheme.textSecondary)
                        }
                        Spacer()
                        Text(problem.needsReview ? "Review" : "Mastered")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundStyle(problem.needsReview ? DeskTheme.warning : DeskTheme.success)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background((problem.needsReview ? DeskTheme.warning : DeskTheme.success).opacity(0.14), in: Capsule())
                    }
                    .padding(10)
                    .background(
                        store.selectedProblemID == problem.id ? DeskTheme.surfaceHigh : DeskTheme.surfaceLow,
                        in: RoundedRectangle(cornerRadius: 8)
                    )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }

    private func problemDetailCard(_ problem: DsaProblem) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(problem.title)
                    .font(.system(size: 14, weight: .semibold))
                Spacer()
                Button(problem.needsReview ? "Mark Mastered" : "Needs Review") {
                    store.toggleProblemReview(problem)
                }
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(DeskTheme.secondary)
            }
            HStack(spacing: 12) {
                Text("Time: \(problem.timeNote)")
                Text("Space: \(problem.spaceNote)")
                Text("\(problem.attempts) attempts")
            }
            .font(.system(size: 11, design: .monospaced))
            .foregroundStyle(DeskTheme.primary)
            Text("Approach: \(problem.approach)")
                .font(.system(size: 12))
                .foregroundStyle(DeskTheme.textSecondary)
        }
        .padding(DeskTheme.gutterMD)
        .deskGlassCard()
    }
}

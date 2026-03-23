import SwiftUI

struct RecommendationResultView: View {
    let result: RecommendationResult
    let showsDoneButton: Bool
    let showsSavedStatus: Bool
    let onDone: () -> Void

    init(
        result: RecommendationResult,
        showsDoneButton: Bool = true,
        showsSavedStatus: Bool = true,
        onDone: @escaping () -> Void
    ) {
        self.result = result
        self.showsDoneButton = showsDoneButton
        self.showsSavedStatus = showsSavedStatus
        self.onDone = onDone
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                heroCard
                infoCard(title: "Why This Recommendation", items: result.reasons)
                infoCard(title: "What To Do Next", items: result.nextSteps)
                infoCard(title: "Seek Care Sooner If", items: result.warningSigns)
                safetyFooter

                if showsDoneButton {
                    Button(action: onDone) {
                        Text("Done")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(actionTint)
                }
            }
            .padding(20)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Recommendation")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var heroCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            RecommendationBadgeView(category: result.category)

            Text(result.headline)
                .font(.title.bold())

            Text(result.summary)
                .foregroundStyle(.secondary)

            if showsSavedStatus {
                Label("This assessment has been saved on this device.", systemImage: "checkmark.circle")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .cardStyle()
    }

    private func infoCard(title: String, items: [String]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)

            ForEach(items, id: \.self) { item in
                Label(item, systemImage: "circle.fill")
                    .labelStyle(ResultLabelStyle())
            }
        }
        .cardStyle()
    }

    private var actionTint: Color {
        switch result.category {
        case .urgentNow: .red
        case .careWithin24Hours: .orange
        case .homeCareWatch: .green
        }
    }

    private var safetyFooter: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Important")
                .font(.headline)

            Text("This result is based on the answers entered in the app and does not replace a clinician or imaging.")
                .foregroundStyle(.secondary)
        }
        .cardStyle()
    }
}

private struct ResultLabelStyle: LabelStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .top, spacing: 10) {
            configuration.icon
                .font(.system(size: 6))
                .padding(.top, 7)
                .foregroundStyle(.secondary)

            configuration.title
                .foregroundStyle(.primary)
        }
    }
}

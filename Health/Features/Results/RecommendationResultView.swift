import SwiftUI

struct RecommendationResultView: View {
    let result: RecommendationResult
    let onDone: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                heroCard
                infoCard(title: "Why This Recommendation", items: result.reasons)
                infoCard(title: "What To Do Next", items: result.nextSteps)
                infoCard(title: "Seek Care Sooner If", items: result.warningSigns)

                Button(action: onDone) {
                    Text("Done")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                }
                .buttonStyle(.borderedProminent)
                .tint(actionTint)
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

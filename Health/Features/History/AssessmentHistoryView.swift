import SwiftUI

struct AssessmentHistoryView: View {
    @EnvironmentObject private var assessmentStore: AssessmentStore

    var body: some View {
        Group {
            if assessmentStore.assessments.isEmpty {
                emptyState
            } else {
                List {
                    ForEach(assessmentStore.assessments) { assessment in
                        NavigationLink {
                            AssessmentDetailView(assessment: assessment)
                        } label: {
                            VStack(alignment: .leading, spacing: 6) {
                                HStack {
                                    Text(assessment.bodyArea.title)
                                        .font(.headline)

                                    Spacer()

                                    RecommendationBadgeView(category: assessment.recommendationResult.category)
                                }

                                Text(assessment.createdAt, format: Date.FormatStyle(date: .abbreviated, time: .shortened))
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)

                                Text(assessment.recommendationResult.headline)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(2)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    .onDelete(perform: assessmentStore.delete)
                }
            }
        }
        .navigationTitle("Assessment History")
        .toolbar {
            if !assessmentStore.assessments.isEmpty {
                ToolbarItem(placement: .topBarTrailing) {
                    EditButton()
                }
            }
        }
    }

    private var emptyState: some View {
        ContentUnavailableView(
            "No Saved Assessments",
            systemImage: "clock.arrow.trianglehead.counterclockwise.rotate.90",
            description: Text("Completed triage results will appear here once you finish an assessment.")
        )
    }
}

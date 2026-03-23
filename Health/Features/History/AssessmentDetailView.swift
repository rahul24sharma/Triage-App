import SwiftUI

struct AssessmentDetailView: View {
    let assessment: Assessment

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                RecommendationResultView(
                    result: assessment.recommendationResult,
                    showsDoneButton: false,
                    showsSavedStatus: false,
                    onDone: {}
                )
                    .allowsHitTesting(false)

                if assessment.photoPath != nil {
                    photoCard
                }

                intakeCard
            }
            .padding(20)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Assessment Detail")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var photoCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Attached Photo")
                .font(.headline)

            AssessmentPhotoView(path: assessment.photoPath)
        }
        .cardStyle()
    }

    private var intakeCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Reported Intake")
                .font(.headline)

            detailRow(label: "Body Area", value: assessment.bodyArea.title)
            detailRow(label: "Side", value: assessment.bodySide.title)
            detailRow(label: "Mechanism", value: assessment.mechanism.title)
            detailRow(label: "Pain", value: "\(assessment.painScore)/10")
            detailRow(label: "Swelling", value: assessment.swellingLevel.title)
            detailRow(label: "Bruising", value: boolText(assessment.bruisingPresent))
            detailRow(label: "Bear Weight", value: optionalBoolText(assessment.canBearWeight))
            detailRow(label: "Use Limb", value: optionalBoolText(assessment.canUseLimbNormally))
            detailRow(label: "Deformity", value: boolText(assessment.visibleDeformity))
            detailRow(label: "Open Injury", value: boolText(assessment.openInjury))
            detailRow(label: "Numbness", value: boolText(assessment.numbnessOrTingling))
            detailRow(label: "Cold or Pale", value: boolText(assessment.limbColdOrPale))
            detailRow(label: "Worsening", value: boolText(assessment.symptomsWorsening))
        }
        .cardStyle()
    }

    private func detailRow(label: String, value: String) -> some View {
        HStack {
            Text(label)
                .foregroundStyle(.secondary)

            Spacer()

            Text(value)
                .fontWeight(.medium)
        }
    }

    private func boolText(_ value: Bool) -> String {
        value ? "Yes" : "No"
    }

    private func optionalBoolText(_ value: Bool?) -> String {
        switch value {
        case .some(true): "Yes"
        case .some(false): "No"
        case .none: "Not answered"
        }
    }
}

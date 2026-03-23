import SwiftUI

struct AssessmentSummaryView: View {
    let draft: AssessmentDraft

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Current Answers")
                .font(.headline)

            summaryRow(label: "Area", value: draft.bodyArea?.title ?? "Not selected")
            summaryRow(label: "Side", value: draft.bodySide.title)
            summaryRow(label: "Mechanism", value: draft.mechanism?.title ?? "Not selected")
            summaryRow(label: "Pain", value: "\(draft.painScore)/10")
            summaryRow(label: "Swelling", value: draft.swellingLevel.title)
            summaryRow(label: "Bruising", value: boolText(draft.bruisingPresent))
            summaryRow(label: "Bear Weight", value: optionalBoolText(draft.canBearWeight))
            summaryRow(label: "Use Limb", value: optionalBoolText(draft.canUseLimbNormally))
            summaryRow(label: "Deformity", value: boolText(draft.visibleDeformity))
            summaryRow(label: "Open Injury", value: boolText(draft.openInjury))
            summaryRow(label: "Numbness", value: boolText(draft.numbnessOrTingling))
            summaryRow(label: "Cold or Pale", value: boolText(draft.limbColdOrPale))
            summaryRow(label: "Worsening", value: boolText(draft.symptomsWorsening))
            summaryRow(label: "Photo", value: draft.photoPath == nil ? "Not attached" : "Attached")

            if draft.isCompleteForTriage {
                Text("This intake is ready for the triage engine.")
                    .font(.footnote)
                    .foregroundStyle(.green)
            }
        }
        .cardStyle()
    }

    private func summaryRow(label: String, value: String) -> some View {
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

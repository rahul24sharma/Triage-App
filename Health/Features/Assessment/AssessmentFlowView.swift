import SwiftUI

struct AssessmentFlowView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var assessmentStore: AssessmentStore

    private let triageEngine = TriageEngine()

    @State private var draft = AssessmentDraft()
    @State private var stepIndex = AssessmentStep.bodyArea.rawValue
    @State private var recommendationResult: RecommendationResult?
    @State private var showCloseConfirmation = false

    var body: some View {
        NavigationStack {
            Group {
                if let recommendationResult {
                    RecommendationResultView(result: recommendationResult) {
                        dismiss()
                    }
                } else {
                    VStack(spacing: 0) {
                        progressHeader

                        ScrollView {
                            VStack(alignment: .leading, spacing: 24) {
                                if shouldShowUrgentWarning {
                                    urgentWarningCard
                                }

                                stepContent
                                AssessmentSummaryView(draft: draft)
                            }
                            .padding(20)
                        }

                        actionBar
                            .padding(20)
                            .background(.bar)
                    }
                }
            }
            .navigationTitle("New Assessment")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Close") {
                        handleCloseTapped()
                    }
                }
            }
            .alert("Discard This Assessment?", isPresented: $showCloseConfirmation) {
                Button("Keep Editing", role: .cancel) {}
                Button("Discard", role: .destructive) {
                    dismiss()
                }
            } message: {
                Text("Your current answers have not been finished yet.")
            }
        }
    }

    private var progressHeader: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(currentStep.title)
                .font(.title2.bold())

            ProgressView(value: Double(stepIndex + 1), total: Double(AssessmentStep.allCases.count))
                .accessibilityLabel("Assessment progress")
                .accessibilityValue("Step \(stepIndex + 1) of \(AssessmentStep.allCases.count)")

            Text("Step \(stepIndex + 1) of \(AssessmentStep.allCases.count)")
                .font(.footnote)
                .foregroundStyle(.secondary)

            Text("You can stop anytime. Finished results are saved automatically.")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background)
    }

    @ViewBuilder
    private var stepContent: some View {
        switch currentStep {
        case .bodyArea:
            QuestionCard(
                title: "Where is the injury?",
                subtitle: "Choose the main area you want to assess."
            ) {
                ForEach(BodyArea.allCases) { area in
                    SelectableRow(title: area.title, isSelected: draft.bodyArea == area) {
                        draft.bodyArea = area
                    }
                }
            }
        case .bodySide:
            QuestionCard(
                title: "Which side of the body is injured?",
                subtitle: "Pick the side that best matches the injury."
            ) {
                ForEach(BodySide.allCases) { side in
                    SelectableRow(title: side.title, isSelected: draft.bodySide == side) {
                        draft.bodySide = side
                    }
                }
            }
        case .mechanism:
            QuestionCard(
                title: "How did the injury happen?",
                subtitle: "This helps us understand the likely severity."
            ) {
                ForEach(InjuryMechanism.allCases) { mechanism in
                    SelectableRow(title: mechanism.title, isSelected: draft.mechanism == mechanism) {
                        draft.mechanism = mechanism
                    }
                }
            }
        case .pain:
            QuestionCard(
                title: "How bad is the pain right now?",
                subtitle: "Use a 0 to 10 scale, where 0 is no pain and 10 is the worst pain."
            ) {
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Pain Score")
                            .foregroundStyle(.secondary)

                        Spacer()

                        Text("\(draft.painScore)/10")
                            .font(.headline)
                    }

                    Slider(
                        value: Binding(
                            get: { Double(draft.painScore) },
                            set: { draft.painScore = Int($0.rounded()) }
                        ),
                        in: 0...10,
                        step: 1
                    )

                    HStack {
                        Text("0")
                        Spacer()
                        Text("10")
                    }
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                }
            }
        case .swelling:
            VStack(spacing: 24) {
                QuestionCard(
                    title: "How much swelling do you see?",
                    subtitle: "Pick the option that best matches the injured area."
                ) {
                    ForEach(SwellingLevel.allCases) { level in
                        SelectableRow(title: level.title, isSelected: draft.swellingLevel == level) {
                            draft.swellingLevel = level
                        }
                    }
                }

                BooleanQuestionCard(
                    title: "Is there visible bruising?",
                    subtitle: "Bruising after impact or a fall can increase concern.",
                    yesLabel: "Yes, there is bruising",
                    noLabel: "No bruising",
                    selection: draft.bruisingPresent
                ) { value in
                    draft.bruisingPresent = value
                }
            }
        case .function:
            VStack(spacing: 24) {
                BooleanQuestionCard(
                    title: "Can you put weight on it or walk four steps?",
                    subtitle: "This matters most for foot, ankle, or knee injuries.",
                    yesLabel: "Yes, I can bear weight",
                    noLabel: "No, I cannot bear weight",
                    selection: draft.canBearWeight
                ) { value in
                    draft.canBearWeight = value
                }

                BooleanQuestionCard(
                    title: "Can you use the injured limb normally?",
                    subtitle: "Think about moving, gripping, lifting, or using the joint in a usual way.",
                    yesLabel: "Yes, mostly normal use",
                    noLabel: "No, normal use is limited",
                    selection: draft.canUseLimbNormally
                ) { value in
                    draft.canUseLimbNormally = value
                }
            }
        case .redFlags:
            VStack(spacing: 24) {
                BooleanQuestionCard(
                    title: "Is there visible deformity?",
                    subtitle: "For example, the limb looks bent, shifted, or out of place.",
                    yesLabel: "Yes, there is deformity",
                    noLabel: "No deformity",
                    selection: draft.visibleDeformity
                ) { value in
                    draft.visibleDeformity = value
                }

                BooleanQuestionCard(
                    title: "Is there an open wound near the injury?",
                    subtitle: "Open wounds can change how urgently the injury should be checked.",
                    yesLabel: "Yes, there is an open wound",
                    noLabel: "No open wound",
                    selection: draft.openInjury
                ) { value in
                    draft.openInjury = value
                }

                BooleanQuestionCard(
                    title: "Do you have numbness or tingling?",
                    subtitle: "Loss of sensation can be a warning sign.",
                    yesLabel: "Yes, numbness or tingling",
                    noLabel: "No numbness or tingling",
                    selection: draft.numbnessOrTingling
                ) { value in
                    draft.numbnessOrTingling = value
                }

                BooleanQuestionCard(
                    title: "Does the injured limb look cold or pale?",
                    subtitle: "Changes in color or temperature can be urgent.",
                    yesLabel: "Yes, it looks cold or pale",
                    noLabel: "No, it looks normal",
                    selection: draft.limbColdOrPale
                ) { value in
                    draft.limbColdOrPale = value
                }

                BooleanQuestionCard(
                    title: "Are symptoms getting worse?",
                    subtitle: "Rapid worsening can be a reason to seek care sooner.",
                    yesLabel: "Yes, symptoms are worsening",
                    noLabel: "No, symptoms are stable",
                    selection: draft.symptomsWorsening
                ) { value in
                    draft.symptomsWorsening = value
                }
            }
        case .photo:
            PhotoAttachmentCard(photoPath: $draft.photoPath)
        }
    }

    private var actionBar: some View {
        HStack(spacing: 12) {
            Button("Back") {
                stepIndex -= 1
            }
            .buttonStyle(.bordered)
            .disabled(stepIndex == 0)

            Button(primaryButtonTitle) {
                if isLastStep {
                    let result = triageEngine.evaluate(draft)
                    recommendationResult = result

                    if let assessment = draft.makeAssessment(recommendationResult: result) {
                        assessmentStore.add(assessment)
                    }
                } else {
                    stepIndex += 1
                }
            }
            .buttonStyle(.borderedProminent)
            .frame(maxWidth: .infinity)
            .disabled(!canAdvance)
        }
    }

    private var canAdvance: Bool {
        switch currentStep {
        case .bodyArea:
            draft.bodyArea != nil
        case .bodySide:
            true
        case .mechanism:
            draft.mechanism != nil
        case .pain:
            true
        case .swelling:
            true
        case .function:
            draft.canBearWeight != nil && draft.canUseLimbNormally != nil
        case .redFlags:
            true
        case .photo:
            true
        }
    }

    private var isLastStep: Bool {
        stepIndex == AssessmentStep.allCases.count - 1
    }

    private var primaryButtonTitle: String {
        isLastStep ? "See Recommendation" : "Continue"
    }

    private var currentStep: AssessmentStep {
        AssessmentStep(rawValue: stepIndex) ?? .bodyArea
    }

    private var shouldShowUrgentWarning: Bool {
        draft.visibleDeformity || draft.openInjury || draft.numbnessOrTingling || draft.limbColdOrPale
    }

    private var urgentWarningCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label("Urgent warning signs reported", systemImage: "exclamationmark.triangle.fill")
                .font(.headline)
                .foregroundStyle(.red)

            Text("These answers may require urgent in-person evaluation. We’ll use them in the triage decision step next.")
                .foregroundStyle(.secondary)
        }
        .cardStyle()
    }

    private func handleCloseTapped() {
        if recommendationResult != nil || !hasStartedAssessment {
            dismiss()
        } else {
            showCloseConfirmation = true
        }
    }

    private var hasStartedAssessment: Bool {
        stepIndex > 0 || draft.bodyArea != nil || draft.mechanism != nil
    }
}

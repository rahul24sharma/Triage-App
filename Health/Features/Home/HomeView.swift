import SwiftUI

struct HomeView: View {
    @AppStorage("hasAcceptedDisclaimer") private var hasAcceptedDisclaimer = false
    @State private var isShowingAssessment = false

    private let plannedSteps = [
        "Assess injury symptoms with a guided questionnaire",
        "Apply conservative triage rules for safe next-step guidance",
        "Save completed assessments locally for follow-up",
        "Add optional photo capture in a later milestone"
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    heroCard
                    primaryActionsCard
                    foundationCard
                    roadmapCard
                }
                .padding(20)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Health")
            .fullScreenCover(isPresented: disclaimerBinding) {
                DisclaimerView {
                    hasAcceptedDisclaimer = true
                }
            }
            .sheet(isPresented: $isShowingAssessment) {
                AssessmentFlowView()
            }
        }
    }

    private var heroCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Sprain vs Fracture Triage")
                .font(.largeTitle.bold())

            Text("A local-first iPhone app that will help users decide whether they should seek urgent care, get checked soon, or monitor an injury at home.")
                .font(.body)
                .foregroundStyle(.secondary)

            Label("Milestone 2 intake flow has started", systemImage: "checkmark.circle.fill")
                .font(.headline)
                .foregroundStyle(.green)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private var primaryActionsCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Start Here")
                .font(.title3.bold())

            Text(hasAcceptedDisclaimer ? "You can begin the first assessment steps now." : "You need to review the safety disclaimer before using the assessment flow.")
                .foregroundStyle(.secondary)

            Button {
                if hasAcceptedDisclaimer {
                    isShowingAssessment = true
                } else {
                    hasAcceptedDisclaimer = false
                }
            } label: {
                Text(hasAcceptedDisclaimer ? "Start Assessment" : "Review Safety Disclaimer")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)

            if hasAcceptedDisclaimer {
                Label("Disclaimer accepted on this device", systemImage: "checkmark.shield")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private var foundationCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("What We Set Up")
                .font(.title3.bold())

            Text("The app now has the real domain skeleton instead of the default Xcode template.")
                .foregroundStyle(.secondary)

            Label("Assessment model and enums", systemImage: "cross.case")
            Label("Assessment draft for intake flow", systemImage: "square.and.pencil")
            Label("Root app structure for feature-based growth", systemImage: "square.grid.2x2")
            Label("Documentation-led roadmap", systemImage: "doc.text")
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private var roadmapCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Next Build Steps")
                .font(.title3.bold())

            ForEach(plannedSteps, id: \.self) { step in
                Label(step, systemImage: "arrow.right.circle")
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private var disclaimerBinding: Binding<Bool> {
        Binding(
            get: { !hasAcceptedDisclaimer },
            set: { isPresented in
                if !isPresented {
                    hasAcceptedDisclaimer = true
                }
            }
        )
    }
}

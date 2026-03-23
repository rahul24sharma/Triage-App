import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var assessmentStore: AssessmentStore
    @AppStorage("hasAcceptedDisclaimer") private var hasAcceptedDisclaimer = false
    @State private var isShowingAssessment = false

    private let plannedSteps = [
        "Assessment takes around 2 minutes",
        "Recommendations stay conservative and safety-first",
        "Completed assessments are saved only on this device",
        "Photo capture can be added after the core flow feels solid"
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    heroCard
                    primaryActionsCard
                    historyCard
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

            Text("A private, local-first injury triage app to help users decide whether they should seek urgent care, get checked soon, or monitor an injury at home.")
                .font(.body)
                .foregroundStyle(.secondary)

            Label("Milestone 4 local history is now part of the app", systemImage: "checkmark.circle.fill")
                .font(.headline)
                .foregroundStyle(.green)

            HStack(spacing: 12) {
                infoPill(title: "About 2 min", systemImage: "timer")
                infoPill(title: "On-device only", systemImage: "lock.shield")
                infoPill(title: "Safety-first", systemImage: "cross.case")
            }
            .padding(.top, 4)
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

                Text("Use this when the injury is recent and you want guidance on the next step.")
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
            Label("Local JSON-based assessment persistence", systemImage: "externaldrive")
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

    private var historyCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Saved Assessments")
                .font(.title3.bold())

            Text("\(assessmentStore.assessments.count) saved on this device")
                .foregroundStyle(.secondary)

            NavigationLink {
                AssessmentHistoryView()
            } label: {
                Text("View Assessment History")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
            }
            .buttonStyle(.bordered)

            if let latest = assessmentStore.assessments.first {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Latest saved result")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.secondary)

                    Text("\(latest.bodyArea.title) on \(latest.createdAt, format: Date.FormatStyle(date: .abbreviated, time: .shortened))")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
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

    private func infoPill(title: String, systemImage: String) -> some View {
        Label(title, systemImage: systemImage)
            .font(.caption.weight(.semibold))
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(Color(.secondarySystemBackground))
            .clipShape(Capsule())
    }
}

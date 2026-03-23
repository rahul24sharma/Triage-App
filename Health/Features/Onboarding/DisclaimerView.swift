import SwiftUI

struct DisclaimerView: View {
    let onContinue: () -> Void

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    headerCard
                    whatToExpectCard
                    safetyCard
                    limitsCard
                    continueButton
                }
                .padding(20)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Before You Start")
        }
    }

    private var headerCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("This app gives triage support, not a diagnosis.")
                .font(.title.bold())

            Text("It helps users decide whether they may need urgent care, a near-term medical visit, or careful monitoring at home.")
                .foregroundStyle(.secondary)
        }
        .cardStyle()
    }

    private var whatToExpectCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("What to expect")
                .font(.headline)

            Label("A short guided injury questionnaire", systemImage: "list.bullet.clipboard")
            Label("A safety-first recommendation", systemImage: "checklist")
            Label("A result saved only on this device", systemImage: "lock")
        }
        .cardStyle()
    }

    private var safetyCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Get urgent help now if there is:")
                .font(.headline)

            Label("An open wound or exposed bone", systemImage: "cross.case.fill")
            Label("Visible deformity", systemImage: "exclamationmark.triangle.fill")
            Label("A cold, pale, or numb limb", systemImage: "hand.raised.fill")
            Label("Severe pain that is rapidly worsening", systemImage: "bolt.fill")
        }
        .cardStyle()
    }

    private var limitsCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Important to know")
                .font(.headline)

            Text("Recommendations are based on the answers entered in the app.")
            Text("This does not replace a doctor, imaging, or emergency care.")
            Text("If you feel unsafe or unsure, seek medical care.")
        }
        .foregroundStyle(.secondary)
        .cardStyle()
    }

    private var continueButton: some View {
        Button(action: onContinue) {
            Text("I Understand, Start Check")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
        }
        .buttonStyle(.borderedProminent)
        .tint(.red)
    }
}

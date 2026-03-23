import SwiftUI

struct RecommendationBadgeView: View {
    let category: TriageRecommendation

    var body: some View {
        Text(category.title)
            .font(.subheadline.bold())
            .foregroundStyle(foregroundColor)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(backgroundColor)
            .clipShape(Capsule())
    }

    private var foregroundColor: Color {
        switch category {
        case .urgentNow: .red
        case .careWithin24Hours: .orange
        case .homeCareWatch: .green
        }
    }

    private var backgroundColor: Color {
        foregroundColor.opacity(0.12)
    }
}

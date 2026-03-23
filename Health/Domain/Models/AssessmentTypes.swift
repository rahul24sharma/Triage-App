import Foundation

enum AssessmentStatus: String, Codable, CaseIterable {
    case draft
    case completed
    case archived
}

enum BodyArea: String, Codable, CaseIterable, Identifiable {
    case ankle
    case foot
    case wrist
    case hand
    case knee
    case elbow
    case otherLimb

    var id: String { rawValue }

    var title: String {
        switch self {
        case .ankle: "Ankle"
        case .foot: "Foot"
        case .wrist: "Wrist"
        case .hand: "Hand"
        case .knee: "Knee"
        case .elbow: "Elbow"
        case .otherLimb: "Other Limb"
        }
    }
}

enum BodySide: String, Codable, CaseIterable, Identifiable {
    case left
    case right
    case unknown

    var id: String { rawValue }

    var title: String {
        switch self {
        case .left: "Left"
        case .right: "Right"
        case .unknown: "Not sure"
        }
    }
}

enum InjuryMechanism: String, Codable, CaseIterable, Identifiable {
    case twist
    case fall
    case directBlow
    case sports
    case unknown

    var id: String { rawValue }

    var title: String {
        switch self {
        case .twist: "Twist"
        case .fall: "Fall"
        case .directBlow: "Direct Blow"
        case .sports: "Sports Injury"
        case .unknown: "Not Sure"
        }
    }
}

enum SwellingLevel: String, Codable, CaseIterable, Identifiable {
    case none
    case mild
    case moderate
    case severe

    var id: String { rawValue }

    var title: String {
        rawValue.capitalized
    }
}

enum TriageRecommendation: String, Codable, CaseIterable, Identifiable {
    case urgentNow
    case careWithin24Hours
    case homeCareWatch

    var id: String { rawValue }

    var title: String {
        switch self {
        case .urgentNow: "Urgent Care Now"
        case .careWithin24Hours: "Get Care Within 24 Hours"
        case .homeCareWatch: "Home Care and Watchful Monitoring"
        }
    }
}

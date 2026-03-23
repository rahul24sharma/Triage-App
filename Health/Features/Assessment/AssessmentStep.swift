import Foundation

enum AssessmentStep: Int, CaseIterable {
    case bodyArea
    case bodySide
    case mechanism
    case pain
    case swelling
    case function
    case redFlags
    case photo

    var title: String {
        switch self {
        case .bodyArea: "Injury Area"
        case .bodySide: "Body Side"
        case .mechanism: "How It Happened"
        case .pain: "Pain Level"
        case .swelling: "Swelling and Bruising"
        case .function: "How Well You Can Use It"
        case .redFlags: "Urgent Warning Signs"
        case .photo: "Optional Photo"
        }
    }
}

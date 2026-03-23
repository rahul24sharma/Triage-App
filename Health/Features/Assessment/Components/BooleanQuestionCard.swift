import SwiftUI

struct BooleanQuestionCard: View {
    let title: String
    let subtitle: String
    let yesLabel: String
    let noLabel: String
    let selection: Bool?
    let onChange: (Bool) -> Void

    var body: some View {
        QuestionCard(title: title, subtitle: subtitle) {
            SelectableRow(title: yesLabel, isSelected: selection == true) {
                onChange(true)
            }

            SelectableRow(title: noLabel, isSelected: selection == false) {
                onChange(false)
            }
        }
    }
}

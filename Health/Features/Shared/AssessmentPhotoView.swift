import SwiftUI
import UIKit

struct AssessmentPhotoView: View {
    let path: String?

    private let photoStorageService = PhotoStorageService()

    var body: some View {
        if let image = photoStorageService.loadImage(from: path) {
            Image(uiImage: image)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        }
    }
}

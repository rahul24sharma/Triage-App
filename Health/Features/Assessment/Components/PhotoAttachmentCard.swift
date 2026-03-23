import SwiftUI
import PhotosUI
import UIKit

struct PhotoAttachmentCard: View {
    @Binding var photoPath: String?

    @State private var selectedItem: PhotosPickerItem?
    @State private var previewImage: UIImage?
    @State private var loadError: String?

    private let photoStorageService = PhotoStorageService()

    var body: some View {
        QuestionCard(
            title: "Add an optional photo",
            subtitle: "This is saved only on your device as part of the assessment record. It is not used to diagnose the injury."
        ) {
            if let previewImage {
                Image(uiImage: previewImage)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            } else {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(Color(.secondarySystemBackground))
                    .frame(height: 180)
                    .overlay {
                        VStack(spacing: 8) {
                            Image(systemName: "photo")
                                .font(.system(size: 28))
                                .foregroundStyle(.secondary)

                            Text("No photo attached")
                                .foregroundStyle(.secondary)
                        }
                    }
            }

            PhotosPicker(selection: $selectedItem, matching: .images) {
                Label(previewImage == nil ? "Choose Photo" : "Replace Photo", systemImage: "photo.on.rectangle")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
            }
            .buttonStyle(.bordered)

            if previewImage != nil {
                Button(role: .destructive) {
                    previewImage = nil
                    photoPath = nil
                } label: {
                    Text("Remove Photo")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }

            if let loadError {
                Text(loadError)
                    .font(.footnote)
                    .foregroundStyle(.red)
            }
        }
        .task(id: selectedItem) {
            await loadSelectedPhoto()
        }
        .onAppear {
            if previewImage == nil {
                previewImage = photoStorageService.loadImage(from: photoPath)
            }
        }
    }

    private func loadSelectedPhoto() async {
        guard let selectedItem else { return }

        do {
            guard let data = try await selectedItem.loadTransferable(type: Data.self),
                  let image = UIImage(data: data),
                  let jpegData = image.jpegData(compressionQuality: 0.85) else {
                loadError = "Could not load the selected photo."
                return
            }

            let path = try photoStorageService.saveJPEGData(jpegData)
            previewImage = UIImage(data: jpegData)
            photoPath = path
            loadError = nil
        } catch {
            loadError = "Could not save the selected photo."
        }
    }
}

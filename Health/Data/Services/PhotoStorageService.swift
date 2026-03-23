import Foundation
import UIKit

struct PhotoStorageService {
    private let fileManager: FileManager
    private let baseURL: URL

    init(fileManager: FileManager = .default) {
        self.fileManager = fileManager
        let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first
            ?? URL(fileURLWithPath: NSTemporaryDirectory(), isDirectory: true)
        self.baseURL = documentsURL.appendingPathComponent("AssessmentPhotos", isDirectory: true)
    }

    func saveJPEGData(_ data: Data) throws -> String {
        try createDirectoryIfNeeded()

        let fileURL = baseURL.appendingPathComponent("\(UUID().uuidString).jpg")
        try data.write(to: fileURL, options: [.atomic])
        return fileURL.path
    }

    func loadImage(from path: String?) -> UIImage? {
        guard let path else { return nil }
        return UIImage(contentsOfFile: path)
    }

    private func createDirectoryIfNeeded() throws {
        if !fileManager.fileExists(atPath: baseURL.path) {
            try fileManager.createDirectory(at: baseURL, withIntermediateDirectories: true)
        }
    }
}

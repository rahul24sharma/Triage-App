import Foundation
import Combine

@MainActor
final class AssessmentStore: ObservableObject {
    @Published private(set) var assessments: [Assessment] = []

    private let fileManager: FileManager
    private let storageURL: URL

    init(fileManager: FileManager = .default) {
        self.fileManager = fileManager

        let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first
            ?? URL(fileURLWithPath: NSTemporaryDirectory(), isDirectory: true)
        self.storageURL = documentsURL.appendingPathComponent("assessments.json")

        load()
    }

    func add(_ assessment: Assessment) {
        assessments.insert(assessment, at: 0)
        save()
    }

    func delete(at offsets: IndexSet) {
        for offset in offsets.sorted(by: >) {
            assessments.remove(at: offset)
        }
        save()
    }

    func deleteAll() {
        assessments.removeAll()
        save()
    }

    private func load() {
        guard fileManager.fileExists(atPath: storageURL.path) else {
            assessments = []
            return
        }

        do {
            let data = try Data(contentsOf: storageURL)
            assessments = try JSONDecoder().decode([Assessment].self, from: data)
        } catch {
            assessments = []
        }
    }

    private func save() {
        do {
            let data = try JSONEncoder.prettyPrinted.encode(assessments)
            try data.write(to: storageURL, options: [.atomic])
        } catch {
            assertionFailure("Failed to save assessments: \(error)")
        }
    }
}

private extension JSONEncoder {
    static var prettyPrinted: JSONEncoder {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        return encoder
    }
}

import Foundation

final class ProfileRepository {
    private let fileURL: URL

    init(filename: String = "profiles.json") {
        let base = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        self.fileURL = base.appendingPathComponent(filename)
    }

    func loadAll() -> [ChildProfile] {
        guard let data = try? Data(contentsOf: fileURL) else { return [] }
        return (try? JSONDecoder().decode([ChildProfile].self, from: data)) ?? []
    }

    func saveAll(_ profiles: [ChildProfile]) throws {
        let data = try JSONEncoder().encode(profiles)
        try data.write(to: fileURL, options: .atomic)
    }
}
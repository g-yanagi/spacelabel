import Foundation
import Combine

final class SpaceNameStore: ObservableObject {
    static let shared = SpaceNameStore()

    private let defaultsKey = "spaceNames"

    @Published var names: [Int: String] = [:]

    private init() {
        load()
    }

    func name(for spaceNumber: Int) -> String {
        names[spaceNumber] ?? "Space \(spaceNumber)"
    }

    func setName(_ name: String, for spaceNumber: Int) {
        names[spaceNumber] = name
        save()
    }

    private func load() {
        guard let dict = UserDefaults.standard.dictionary(forKey: defaultsKey) as? [String: String] else {
            return
        }
        var result: [Int: String] = [:]
        for (key, value) in dict {
            if let num = Int(key) {
                result[num] = value
            }
        }
        names = result
    }

    private func save() {
        var dict: [String: String] = [:]
        for (key, value) in names {
            dict[String(key)] = value
        }
        UserDefaults.standard.set(dict, forKey: defaultsKey)
    }
}

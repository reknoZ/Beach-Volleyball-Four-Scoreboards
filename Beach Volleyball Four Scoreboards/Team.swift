import Foundation

struct Team: Identifiable, Equatable {
    let id = UUID()
    let name: String
}

extension [Team] {
    func score(for team: Team) -> Int {
        self.filter { $0 == team }.count
    }
} 
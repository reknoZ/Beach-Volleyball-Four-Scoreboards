import Foundation

enum Gender: String {
    case mens
    case womens
    case mixed
    
    var displayName: String {
        rawValue.capitalized
    }
    
    var symbol: String {
        switch self {
        case .mens: return "♂"
        case .womens: return "♀"
        case .mixed: return "⚥"
        }
    }
}

struct Match: Identifiable {
    let id = UUID()
    let matchNumber: Int
    let gender: Gender
    let team1: Team
    let team2: Team
    var matchSets: [MatchSet] = []
    
    var tournamentMatchNumber: String {
        "\(gender.symbol) \(matchNumber)"
    }
} 
import Foundation

struct MatchSet: Identifiable {
    let id = UUID()
    var scoreHistory: [Team] = []
    let teamOnLeft: Team
    let teamOnRight: Team
    
    var currentServer: String {
        guard !scoreHistory.isEmpty else { return "" }
        
        // Count consecutive serves for the current team
        var consecutiveServes = 1
        let currentTeam = scoreHistory.last!
        for i in (0..<scoreHistory.count-1).reversed() {
            if scoreHistory[i] == currentTeam {
                consecutiveServes += 1
            } else {
                break
            }
        }
        
        // Determine if it's player 1 or 2 based on the pattern
        let isPlayer1 = (consecutiveServes % 2 == 1)
        let side = currentTeam == teamOnLeft ? "A" : "B"
        let player = isPlayer1 ? "1" : "2"
        
        return "\(side)\(player)"
    }
} 
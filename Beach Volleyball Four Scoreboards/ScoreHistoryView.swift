import SwiftUI

struct ScoreHistoryView: View {
    let match: Match
    let scoreHistory: [Team]
    let currentServer: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 2) {
                    ForEach(scoreHistory) { team in
                        Text(team == match.team1 ? "Ⓐ" : "Ⓑ")
                            .font(.system(size: 16))
                            .foregroundColor(team == match.team1 ? .blue : .red)
                    }
                }
            }
            if !scoreHistory.isEmpty {
                Text("Server: \(currentServer)")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 40)
        .padding(.horizontal)
    }
}

#Preview {
    let match = Match(matchNumber: 1, gender: .womens, team1: Team(name: "Team 1"), team2: Team(name: "Team 2"))
    
    return VStack(spacing: 20) {
        // Empty state
        ScoreHistoryView(
            match: match,
            scoreHistory: [],
            currentServer: ""
        )
        
        // Some points scored
        ScoreHistoryView(
            match: match,
            scoreHistory: [
                match.team1,
                match.team1,
                match.team2,
                match.team2,
                match.team1
            ],
            currentServer: "A1"
        )
        
        // Long history
        ScoreHistoryView(
            match: match,
            scoreHistory: (Array(repeating: match.team1, count: 20) + Array(repeating: match.team2, count: 20)).shuffled(),
            currentServer: "B2"
        )
    }
    .padding()
}

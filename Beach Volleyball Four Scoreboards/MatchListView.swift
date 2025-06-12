import SwiftUI

struct MatchListView: View {
    let matches: [Match] = [
        Match(matchNumber: 1, gender: .womens, team1: Team(name: "Team 1"), team2: Team(name: "Team 2")),
        Match(matchNumber: 2, gender: .womens, team1: Team(name: "Team 3"), team2: Team(name: "Team 4")),
        Match(matchNumber: 1, gender: .mens, team1: Team(name: "Team 1"), team2: Team(name: "Team 2")),
        Match(matchNumber: 2, gender: .mens, team1: Team(name: "Team 3"), team2: Team(name: "Team 4"))
    ]
    
    @State private var matchSets: [UUID: MatchSet] = [:]
    @State private var sideSwitchMessage: (matchId: UUID, show: Bool) = (UUID(), false)
    
    private func handlePointScored(match: Match, team: Team) {
        var matchSet = matchSets[match.id] ?? MatchSet(teamOnLeft: match.team1, teamOnRight: match.team2)
        matchSet.scoreHistory.append(team)
        matchSets[match.id] = matchSet
        
        let totalPoints = matchSet.scoreHistory.count
        if totalPoints % 7 == 0 {
            sideSwitchMessage = (match.id, true)
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                sideSwitchMessage.show = false
            }
        }
    }
    
    private func scoreHistoryView(for match: Match, matchSet: MatchSet?) -> some View {
        ScoreHistoryView(
            match: match,
            scoreHistory: matchSet?.scoreHistory ?? [],
            currentServer: matchSet?.currentServer ?? ""
        )
    }
    
    var body: some View {
        VStack(spacing: 30) {
            HStack {
                Text("Ⓐ")
                    .font(.title)
                    .foregroundColor(.blue)
                Spacer()
                Text("Ⓑ")
                    .font(.title)
                    .foregroundColor(.red)
            }
            .padding(.horizontal)
            
            ForEach(matches) { match in
                VStack(spacing: 10) {
                    HStack {
                        HStack(spacing: 8) {
                            Text("🏐")
                                .opacity(matchSets[match.id]?.scoreHistory.last == match.team1 ? 1 : 0.3)
                            Text(match.team1.name)
                                .fontWeight(matchSets[match.id]?.scoreHistory.last == match.team1 ? .bold : .regular)
                        }
                        .onTapGesture {
                            handlePointScored(match: match, team: match.team1)
                        }
                        Spacer()
                        Text("\(matchSets[match.id]?.scoreHistory.score(for: match.team1) ?? 0)")
                            .frame(width: 30)
                            .onTapGesture {
                                handlePointScored(match: match, team: match.team1)
                            }
                        Text(":")
                            .frame(width: 5)
                        Text("\(matchSets[match.id]?.scoreHistory.score(for: match.team2) ?? 0)")
                            .frame(width: 30)
                            .onTapGesture {
                                handlePointScored(match: match, team: match.team2)
                            }
                        Spacer()
                        HStack(spacing: 8) {
                            Text(match.team2.name)
                                .fontWeight(matchSets[match.id]?.scoreHistory.last == match.team2 ? .bold : .regular)
                            Text("🏐")
                                .opacity(matchSets[match.id]?.scoreHistory.last == match.team2 ? 1 : 0.3)
                        }
                        .onTapGesture {
                            handlePointScored(match: match, team: match.team2)
                        }
                    }
                    .padding(.horizontal)
                    
                    scoreHistoryView(for: match, matchSet: matchSets[match.id])
                }
                .overlay {
                    if sideSwitchMessage.matchId == match.id && sideSwitchMessage.show {
                        Text("Side Switch")
                            .font(.headline)
                            .padding(8)
                            .background(Color.black.opacity(0.7))
                            .foregroundColor(.white)
                            .cornerRadius(8)
                            .transition(.opacity)
                            .animation(.easeInOut, value: sideSwitchMessage.show)
                    }
                }
            }
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    MatchListView()
} 

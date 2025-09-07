import Foundation

struct Score {
    let correct: Int
    let total: Int
    
    var percentage: Double {
        guard total > 0 else { return 0 }
        return Double(correct) / Double(total) * 100
    }
}

struct SummaryItem {
    let questionText: String
    let chosenOption: String
    let correctOption: String
    let isCorrect: Bool
    let category: String
    let difficulty: Difficulty
}

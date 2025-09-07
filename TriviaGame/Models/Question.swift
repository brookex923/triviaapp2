import Foundation

enum Difficulty: String, CaseIterable, Codable {
    case easy = "easy"
    case medium = "medium"
    case hard = "hard"
}

struct Question: Identifiable, Codable, Equatable {
    let id: UUID
    let text: String
    let options: [String]       // exactly 4 options
    let correctIndex: Int       // 0...3
    let category: String        // e.g., "Science", "History", "Sports", "Pop Culture", "Tech"
    let difficulty: Difficulty
    
    init(id: UUID = UUID(), text: String, options: [String], correctIndex: Int, category: String, difficulty: Difficulty) {
        self.id = id
        self.text = text
        self.options = options
        self.correctIndex = correctIndex
        self.category = category
        self.difficulty = difficulty
    }
}

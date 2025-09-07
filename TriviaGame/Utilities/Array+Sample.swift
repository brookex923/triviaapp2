import Foundation

extension Array {
    func sample(_ k: Int, withReplacement: Bool = false) -> [Element] {
        guard k > 0 else { return [] }
        guard !isEmpty else { return [] }
        
        if withReplacement {
            return (0..<k).compactMap { _ in randomElement() }
        } else {
            let shuffled = shuffled()
            return Array(shuffled.prefix(Swift.min(k, count)))
        }
    }
}

struct ShuffledQuestion {
    let question: Question
    let shuffledOptions: [String]
    let correctIndex: Int
    
    init(question: Question) {
        self.question = question
        let shuffled = question.options.shuffled()
        self.shuffledOptions = shuffled
        self.correctIndex = shuffled.firstIndex(of: question.options[question.correctIndex]) ?? 0
    }
}

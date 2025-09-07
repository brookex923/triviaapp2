import Foundation

class GameEngine: ObservableObject {
    private let questionRepository: QuestionRepository
    
    init(questionRepository: QuestionRepository) {
        self.questionRepository = questionRepository
    }
    
    func newGame(category: String?, difficulty: Difficulty?) -> [ShuffledQuestion] {
        let filteredQuestions = questionRepository.questions(category: category, difficulty: difficulty)
        
        // If we have fewer than 5 questions after filtering, sample with replacement
        let needsReplacement = filteredQuestions.count < 5
        let selectedQuestions = filteredQuestions.sample(5, withReplacement: needsReplacement)
        
        // Shuffle the selected questions and create ShuffledQuestion objects
        return selectedQuestions.shuffled().map { ShuffledQuestion(question: $0) }
    }
    
    func calculateScore(answers: [Int?], questions: [ShuffledQuestion]) -> Score {
        let correct = zip(answers, questions).reduce(0) { count, pair in
            let (answer, question) = pair
            return count + (answer == question.correctIndex ? 1 : 0)
        }
        
        return Score(correct: correct, total: questions.count)
    }
    
    func createSummary(answers: [Int?], questions: [ShuffledQuestion]) -> [SummaryItem] {
        return zip(answers, questions).map { answer, question in
            let chosenOption = answer != nil ? question.shuffledOptions[answer!] : "No answer"
            let correctOption = question.shuffledOptions[question.correctIndex]
            let isCorrect = answer == question.correctIndex
            
            return SummaryItem(
                questionText: question.question.text,
                chosenOption: chosenOption,
                correctOption: correctOption,
                isCorrect: isCorrect,
                category: question.question.category,
                difficulty: question.question.difficulty
            )
        }
    }
}

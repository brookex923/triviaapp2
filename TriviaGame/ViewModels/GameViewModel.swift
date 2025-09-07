import Foundation
import SwiftUI

class GameViewModel: ObservableObject {
    @Published var currentIndex: Int = 0
    @Published var currentQuestion: ShuffledQuestion?
    @Published var score: Score = Score(correct: 0, total: 5)
    @Published var isCompleted: Bool = false
    @Published var answers: [Int?] = Array(repeating: nil, count: 5)
    @Published var selectedAnswer: Int? = nil
    
    private let gameEngine: GameEngine
    private let settingsViewModel: SettingsViewModel
    private var questions: [ShuffledQuestion] = []
    
    init(gameEngine: GameEngine, settingsViewModel: SettingsViewModel) {
        self.gameEngine = gameEngine
        self.settingsViewModel = settingsViewModel
    }
    
    func startGame() {
        let category = settingsViewModel.selectedCategory == "All" ? nil : settingsViewModel.selectedCategory
        questions = gameEngine.newGame(category: category, difficulty: settingsViewModel.selectedDifficulty)
        
        currentIndex = 0
        answers = Array(repeating: nil, count: 5)
        selectedAnswer = nil
        isCompleted = false
        
        if !questions.isEmpty {
            currentQuestion = questions[0]
        }
    }
    
    func selectOption(_ index: Int) {
        selectedAnswer = index
        answers[currentIndex] = index
        
        // Haptic feedback
        let impactFeedback = UIImpactFeedbackGenerator(style: .medium)
        impactFeedback.impactOccurred()
    }
    
    func nextQuestion() {
        if currentIndex < questions.count - 1 {
            currentIndex += 1
            currentQuestion = questions[currentIndex]
            selectedAnswer = answers[currentIndex]
        } else {
            completeGame()
        }
    }
    
    func restart() {
        startGame()
    }
    
    private func completeGame() {
        score = gameEngine.calculateScore(answers: answers, questions: questions)
        isCompleted = true
        
        // Haptic feedback for completion
        let notificationFeedback = UINotificationFeedbackGenerator()
        notificationFeedback.notificationOccurred(.success)
    }
    
    var summaryItems: [SummaryItem] {
        gameEngine.createSummary(answers: answers, questions: questions)
    }
    
    var canProceed: Bool {
        selectedAnswer != nil
    }
    
    var progressText: String {
        "Question \(currentIndex + 1) of \(questions.count)"
    }
}

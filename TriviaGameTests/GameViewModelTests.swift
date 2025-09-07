import XCTest
@testable import TriviaGame

final class GameViewModelTests: XCTestCase {
    var gameViewModel: GameViewModel!
    var mockGameEngine: MockGameEngine!
    var mockSettingsViewModel: MockSettingsViewModel!
    
    override func setUpWithError() throws {
        mockGameEngine = MockGameEngine()
        mockSettingsViewModel = MockSettingsViewModel()
        gameViewModel = GameViewModel(gameEngine: mockGameEngine, settingsViewModel: mockSettingsViewModel)
    }
    
    override func tearDownWithError() throws {
        gameViewModel = nil
        mockGameEngine = nil
        mockSettingsViewModel = nil
    }
    
    func testStartGame() throws {
        gameViewModel.startGame()
        
        XCTAssertEqual(gameViewModel.currentIndex, 0, "Should start at index 0")
        XCTAssertNotNil(gameViewModel.currentQuestion, "Should have a current question")
        XCTAssertFalse(gameViewModel.isCompleted, "Should not be completed initially")
        XCTAssertEqual(gameViewModel.answers.count, 5, "Should have 5 answer slots")
        XCTAssertNil(gameViewModel.selectedAnswer, "Should have no selected answer initially")
    }
    
    func testSelectOption() throws {
        gameViewModel.startGame()
        
        gameViewModel.selectOption(2)
        
        XCTAssertEqual(gameViewModel.selectedAnswer, 2, "Should set selected answer")
        XCTAssertEqual(gameViewModel.answers[0], 2, "Should set answer in current index")
        XCTAssertTrue(gameViewModel.canProceed, "Should be able to proceed after selection")
    }
    
    func testNextQuestion() throws {
        gameViewModel.startGame()
        gameViewModel.selectOption(1)
        
        gameViewModel.nextQuestion()
        
        XCTAssertEqual(gameViewModel.currentIndex, 1, "Should advance to next question")
        XCTAssertNotNil(gameViewModel.currentQuestion, "Should have a current question")
        XCTAssertEqual(gameViewModel.selectedAnswer, gameViewModel.answers[1], "Should show answer for current question")
    }
    
    func testCompleteGame() throws {
        gameViewModel.startGame()
        
        // Answer all questions
        for i in 0..<5 {
            gameViewModel.selectOption(i % 4)
            if i < 4 {
                gameViewModel.nextQuestion()
            } else {
                gameViewModel.nextQuestion() // This should complete the game
            }
        }
        
        XCTAssertTrue(gameViewModel.isCompleted, "Should be completed after all questions")
        XCTAssertEqual(gameViewModel.score.total, 5, "Should have total score of 5")
    }
    
    func testRestart() throws {
        gameViewModel.startGame()
        gameViewModel.selectOption(1)
        gameViewModel.nextQuestion()
        
        gameViewModel.restart()
        
        XCTAssertEqual(gameViewModel.currentIndex, 0, "Should reset to index 0")
        XCTAssertNotNil(gameViewModel.currentQuestion, "Should have a current question")
        XCTAssertFalse(gameViewModel.isCompleted, "Should not be completed after restart")
        XCTAssertNil(gameViewModel.selectedAnswer, "Should have no selected answer after restart")
    }
    
    func testCanProceed() throws {
        gameViewModel.startGame()
        
        XCTAssertFalse(gameViewModel.canProceed, "Should not be able to proceed without selection")
        
        gameViewModel.selectOption(2)
        
        XCTAssertTrue(gameViewModel.canProceed, "Should be able to proceed after selection")
    }
    
    func testProgressText() throws {
        gameViewModel.startGame()
        
        XCTAssertEqual(gameViewModel.progressText, "Question 1 of 5", "Should show correct progress text")
        
        gameViewModel.nextQuestion()
        
        XCTAssertEqual(gameViewModel.progressText, "Question 2 of 5", "Should show correct progress text after advancing")
    }
    
    func testScoreCalculation() throws {
        gameViewModel.startGame()
        
        // Answer all questions correctly
        for i in 0..<5 {
            let correctAnswer = mockGameEngine.mockQuestions[i].correctIndex
            gameViewModel.selectOption(correctAnswer)
            if i < 4 {
                gameViewModel.nextQuestion()
            } else {
                gameViewModel.nextQuestion() // Complete the game
            }
        }
        
        XCTAssertEqual(gameViewModel.score.correct, 5, "Should have 5 correct answers")
        XCTAssertEqual(gameViewModel.score.percentage, 100.0, "Should have 100% score")
    }
    
    func testSummaryItems() throws {
        gameViewModel.startGame()
        
        // Answer all questions
        for i in 0..<5 {
            gameViewModel.selectOption(i % 4)
            if i < 4 {
                gameViewModel.nextQuestion()
            } else {
                gameViewModel.nextQuestion() // Complete the game
            }
        }
        
        let summaryItems = gameViewModel.summaryItems
        XCTAssertEqual(summaryItems.count, 5, "Should have 5 summary items")
        
        for (index, item) in summaryItems.enumerated() {
            XCTAssertEqual(item.questionText, mockGameEngine.mockQuestions[index].text, "Question text should match")
            XCTAssertEqual(item.category, mockGameEngine.mockQuestions[index].category, "Category should match")
            XCTAssertEqual(item.difficulty, mockGameEngine.mockQuestions[index].difficulty, "Difficulty should match")
        }
    }
}

// Mock classes for testing
class MockGameEngine: GameEngine {
    let mockQuestions: [ShuffledQuestion]
    
    init() {
        let questions = [
            Question(text: "Test Question 1", options: ["A", "B", "C", "D"], correctIndex: 0, category: "Science", difficulty: .easy),
            Question(text: "Test Question 2", options: ["A", "B", "C", "D"], correctIndex: 1, category: "History", difficulty: .medium),
            Question(text: "Test Question 3", options: ["A", "B", "C", "D"], correctIndex: 2, category: "Sports", difficulty: .hard),
            Question(text: "Test Question 4", options: ["A", "B", "C", "D"], correctIndex: 3, category: "Pop Culture", difficulty: .easy),
            Question(text: "Test Question 5", options: ["A", "B", "C", "D"], correctIndex: 0, category: "Tech", difficulty: .medium),
        ]
        
        self.mockQuestions = questions.map { ShuffledQuestion(question: $0) }
        super.init(questionRepository: QuestionRepository())
    }
    
    override func newGame(category: String?, difficulty: Difficulty?) -> [ShuffledQuestion] {
        return mockQuestions
    }
    
    override func calculateScore(answers: [Int?], questions: [ShuffledQuestion]) -> Score {
        let correct = zip(answers, questions).reduce(0) { count, pair in
            let (answer, question) = pair
            return count + (answer == question.correctIndex ? 1 : 0)
        }
        
        return Score(correct: correct, total: questions.count)
    }
    
    override func createSummary(answers: [Int?], questions: [ShuffledQuestion]) -> [SummaryItem] {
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

class MockSettingsViewModel: SettingsViewModel {
    override init(questionRepository: QuestionRepository) {
        super.init(questionRepository: questionRepository)
    }
    
    override var selectedCategory: String {
        get { "All" }
        set { }
    }
    
    override var selectedDifficulty: Difficulty? {
        get { nil }
        set { }
    }
}

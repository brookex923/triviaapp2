import XCTest
@testable import TriviaGame

final class GameEngineTests: XCTestCase {
    var gameEngine: GameEngine!
    var mockRepository: MockQuestionRepository!
    
    override func setUpWithError() throws {
        mockRepository = MockQuestionRepository()
        gameEngine = GameEngine(questionRepository: mockRepository)
    }
    
    override func tearDownWithError() throws {
        gameEngine = nil
        mockRepository = nil
    }
    
    func testNewGameReturnsFiveQuestions() throws {
        let questions = gameEngine.newGame(category: nil, difficulty: nil)
        XCTAssertEqual(questions.count, 5, "Should return exactly 5 questions")
    }
    
    func testNewGameWithCategoryFilter() throws {
        let questions = gameEngine.newGame(category: "Science", difficulty: nil)
        XCTAssertEqual(questions.count, 5, "Should return exactly 5 questions")
        
        for question in questions {
            XCTAssertEqual(question.question.category, "Science", "All questions should be science")
        }
    }
    
    func testNewGameWithDifficultyFilter() throws {
        let questions = gameEngine.newGame(category: nil, difficulty: .easy)
        XCTAssertEqual(questions.count, 5, "Should return exactly 5 questions")
        
        for question in questions {
            XCTAssertEqual(question.question.difficulty, .easy, "All questions should be easy")
        }
    }
    
    func testNewGameWithBothFilters() throws {
        let questions = gameEngine.newGame(category: "Science", difficulty: .easy)
        XCTAssertEqual(questions.count, 5, "Should return exactly 5 questions")
        
        for question in questions {
            XCTAssertEqual(question.question.category, "Science", "All questions should be science")
            XCTAssertEqual(question.question.difficulty, .easy, "All questions should be easy")
        }
    }
    
    func testOptionsAreShuffled() throws {
        let questions = gameEngine.newGame(category: nil, difficulty: nil)
        
        for question in questions {
            // Check that options are shuffled (not in original order)
            let originalOptions = question.question.options
            let shuffledOptions = question.shuffledOptions
            
            // The shuffled options should contain all original options
            XCTAssertEqual(Set(originalOptions), Set(shuffledOptions), "Shuffled options should contain all original options")
            
            // But they might be in a different order
            // We can't guarantee they're different, but we can check the correct index is valid
            XCTAssertTrue(question.correctIndex >= 0 && question.correctIndex < 4, "Correct index should be valid")
        }
    }
    
    func testCorrectnessPreservedAfterShuffling() throws {
        let questions = gameEngine.newGame(category: nil, difficulty: nil)
        
        for question in questions {
            let originalCorrectAnswer = question.question.options[question.question.correctIndex]
            let shuffledCorrectAnswer = question.shuffledOptions[question.correctIndex]
            
            XCTAssertEqual(originalCorrectAnswer, shuffledCorrectAnswer, "Correct answer should be preserved after shuffling")
        }
    }
    
    func testCalculateScore() throws {
        let questions = gameEngine.newGame(category: nil, difficulty: nil)
        let answers: [Int?] = [0, 1, 2, 3, 0] // Some correct, some wrong
        let correctAnswers = questions.map { $0.correctIndex }
        
        let score = gameEngine.calculateScore(answers: answers, questions: questions)
        
        let expectedCorrect = zip(answers, correctAnswers).reduce(0) { count, pair in
            let (answer, correct) = pair
            return count + (answer == correct ? 1 : 0)
        }
        
        XCTAssertEqual(score.correct, expectedCorrect, "Score should match expected correct count")
        XCTAssertEqual(score.total, 5, "Total should be 5")
    }
    
    func testCreateSummary() throws {
        let questions = gameEngine.newGame(category: nil, difficulty: nil)
        let answers: [Int?] = [0, 1, 2, 3, 0]
        
        let summary = gameEngine.createSummary(answers: answers, questions: questions)
        
        XCTAssertEqual(summary.count, 5, "Summary should have 5 items")
        
        for (index, item) in summary.enumerated() {
            XCTAssertEqual(item.questionText, questions[index].question.text, "Question text should match")
            XCTAssertEqual(item.category, questions[index].question.category, "Category should match")
            XCTAssertEqual(item.difficulty, questions[index].question.difficulty, "Difficulty should match")
            
            if let answer = answers[index] {
                XCTAssertEqual(item.chosenOption, questions[index].shuffledOptions[answer], "Chosen option should match")
            } else {
                XCTAssertEqual(item.chosenOption, "No answer", "Should show 'No answer' for nil")
            }
            
            XCTAssertEqual(item.correctOption, questions[index].shuffledOptions[questions[index].correctIndex], "Correct option should match")
            XCTAssertEqual(item.isCorrect, answer == questions[index].correctIndex, "Correctness should match")
        }
    }
}

// Mock repository for testing
class MockQuestionRepository: QuestionRepository {
    private let mockQuestions: [Question]
    
    override init() {
        self.mockQuestions = [
            Question(text: "Test Question 1", options: ["A", "B", "C", "D"], correctIndex: 0, category: "Science", difficulty: .easy),
            Question(text: "Test Question 2", options: ["A", "B", "C", "D"], correctIndex: 1, category: "Science", difficulty: .easy),
            Question(text: "Test Question 3", options: ["A", "B", "C", "D"], correctIndex: 2, category: "History", difficulty: .medium),
            Question(text: "Test Question 4", options: ["A", "B", "C", "D"], correctIndex: 3, category: "History", difficulty: .medium),
            Question(text: "Test Question 5", options: ["A", "B", "C", "D"], correctIndex: 0, category: "Sports", difficulty: .hard),
            Question(text: "Test Question 6", options: ["A", "B", "C", "D"], correctIndex: 1, category: "Sports", difficulty: .hard),
            Question(text: "Test Question 7", options: ["A", "B", "C", "D"], correctIndex: 2, category: "Pop Culture", difficulty: .easy),
            Question(text: "Test Question 8", options: ["A", "B", "C", "D"], correctIndex: 3, category: "Pop Culture", difficulty: .medium),
            Question(text: "Test Question 9", options: ["A", "B", "C", "D"], correctIndex: 0, category: "Tech", difficulty: .hard),
            Question(text: "Test Question 10", options: ["A", "B", "C", "D"], correctIndex: 1, category: "Tech", difficulty: .easy),
        ]
        super.init()
    }
    
    override func allQuestions() -> [Question] {
        return mockQuestions
    }
    
    override func questions(category: String?, difficulty: Difficulty?) -> [Question] {
        var filtered = mockQuestions
        
        if let category = category, category != "All" {
            filtered = filtered.filter { $0.category == category }
        }
        
        if let difficulty = difficulty {
            filtered = filtered.filter { $0.difficulty == difficulty }
        }
        
        return filtered
    }
    
    override func availableCategories() -> [String] {
        let categories = Set(mockQuestions.map { $0.category })
        return ["All"] + categories.sorted()
    }
}

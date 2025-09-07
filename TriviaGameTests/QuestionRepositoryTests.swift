import XCTest
@testable import TriviaGame

final class QuestionRepositoryTests: XCTestCase {
    var repository: QuestionRepository!
    
    override func setUpWithError() throws {
        repository = QuestionRepository()
    }
    
    override func tearDownWithError() throws {
        repository = nil
    }
    
    func testLoadsQuestions() throws {
        let questions = repository.allQuestions()
        XCTAssertEqual(questions.count, 30, "Should load exactly 30 questions")
    }
    
    func testQuestionsHaveValidStructure() throws {
        let questions = repository.allQuestions()
        
        for question in questions {
            XCTAssertEqual(question.options.count, 4, "Each question should have exactly 4 options")
            XCTAssertTrue(question.correctIndex >= 0 && question.correctIndex < 4, "Correct index should be between 0 and 3")
            XCTAssertFalse(question.text.isEmpty, "Question text should not be empty")
            XCTAssertFalse(question.category.isEmpty, "Category should not be empty")
        }
    }
    
    func testFilterByCategory() throws {
        let scienceQuestions = repository.questions(category: "Science", difficulty: nil)
        XCTAssertGreaterThan(scienceQuestions.count, 0, "Should have science questions")
        
        for question in scienceQuestions {
            XCTAssertEqual(question.category, "Science", "All filtered questions should be science")
        }
    }
    
    func testFilterByDifficulty() throws {
        let easyQuestions = repository.questions(category: nil, difficulty: .easy)
        XCTAssertGreaterThan(easyQuestions.count, 0, "Should have easy questions")
        
        for question in easyQuestions {
            XCTAssertEqual(question.difficulty, .easy, "All filtered questions should be easy")
        }
    }
    
    func testFilterByCategoryAndDifficulty() throws {
        let scienceEasyQuestions = repository.questions(category: "Science", difficulty: .easy)
        
        for question in scienceEasyQuestions {
            XCTAssertEqual(question.category, "Science", "All filtered questions should be science")
            XCTAssertEqual(question.difficulty, .easy, "All filtered questions should be easy")
        }
    }
    
    func testAvailableCategories() throws {
        let categories = repository.availableCategories()
        XCTAssertTrue(categories.contains("All"), "Should contain 'All' option")
        XCTAssertTrue(categories.contains("Science"), "Should contain 'Science' category")
        XCTAssertTrue(categories.contains("History"), "Should contain 'History' category")
        XCTAssertTrue(categories.contains("Sports"), "Should contain 'Sports' category")
        XCTAssertTrue(categories.contains("Pop Culture"), "Should contain 'Pop Culture' category")
        XCTAssertTrue(categories.contains("Tech"), "Should contain 'Tech' category")
    }
    
    func testAtLeastFiveQuestionsPerCategory() throws {
        let categories = ["Science", "History", "Sports", "Pop Culture", "Tech"]
        
        for category in categories {
            let questions = repository.questions(category: category, difficulty: nil)
            XCTAssertGreaterThanOrEqual(questions.count, 5, "Should have at least 5 questions for \(category)")
        }
    }
    
    func testAtLeastFiveQuestionsPerDifficulty() throws {
        let difficulties: [Difficulty] = [.easy, .medium, .hard]
        
        for difficulty in difficulties {
            let questions = repository.questions(category: nil, difficulty: difficulty)
            XCTAssertGreaterThanOrEqual(questions.count, 5, "Should have at least 5 questions for \(difficulty)")
        }
    }
}

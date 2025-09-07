import Foundation

class SettingsViewModel: ObservableObject {
    @Published var selectedCategory: String = "All"
    @Published var selectedDifficulty: Difficulty? = nil
    
    private let questionRepository: QuestionRepository
    
    init(questionRepository: QuestionRepository) {
        self.questionRepository = questionRepository
    }
    
    var availableCategories: [String] {
        questionRepository.availableCategories()
    }
    
    var availableDifficulties: [String] {
        ["All"] + Difficulty.allCases.map { $0.rawValue.capitalized }
    }
    
    var selectedDifficultyDisplay: String {
        get {
            selectedDifficulty?.rawValue.capitalized ?? "All"
        }
        set {
            if newValue == "All" {
                selectedDifficulty = nil
            } else {
                selectedDifficulty = Difficulty.allCases.first { $0.rawValue.capitalized == newValue }
            }
        }
    }
    
    func selectCategory(_ category: String) {
        selectedCategory = category
    }
    
    func selectDifficulty(_ difficulty: String) {
        if difficulty == "All" {
            selectedDifficulty = nil
        } else {
            selectedDifficulty = Difficulty.allCases.first { $0.rawValue.capitalized == difficulty }
        }
    }
}

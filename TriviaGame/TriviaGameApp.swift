import SwiftUI

@main
struct TriviaGameApp: App {
    @StateObject private var questionRepository = QuestionRepository()
    
    var body: some Scene {
        WindowGroup {
            HomeView(questionRepository: questionRepository)
                .preferredColorScheme(.none) // Support both light and dark mode
        }
    }
}

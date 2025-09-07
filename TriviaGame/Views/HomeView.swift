import SwiftUI

struct HomeView: View {
    @StateObject private var settingsViewModel: SettingsViewModel
    @State private var showingQuiz = false
    private let questionRepository: QuestionRepository
    
    init(questionRepository: QuestionRepository) {
        self.questionRepository = questionRepository
        self._settingsViewModel = StateObject(wrappedValue: SettingsViewModel(questionRepository: questionRepository))
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                // Header
                VStack(spacing: 16) {
                    Text("🧠")
                        .font(.system(size: 60))
                    
                    Text("Trivia Game")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Test your knowledge with 5 challenging questions!")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding(.top, 40)
                
                Spacer()
                
                // Settings
                VStack(spacing: 24) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Category")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        Picker("Category", selection: $settingsViewModel.selectedCategory) {
                            ForEach(settingsViewModel.availableCategories, id: \.self) { category in
                                Text(category).tag(category)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(.systemGray6))
                        )
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Difficulty")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        Picker("Difficulty", selection: $settingsViewModel.selectedDifficultyDisplay) {
                            ForEach(settingsViewModel.availableDifficulties, id: \.self) { difficulty in
                                Text(difficulty).tag(difficulty)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(.systemGray6))
                        )
                    }
                }
                .padding(.horizontal, 24)
                
                Spacer()
                
                // Start Game Button
                PrimaryButton("Start Game") {
                    showingQuiz = true
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
            .navigationDestination(isPresented: $showingQuiz) {
                QuizView(
                    questionRepository: questionRepository,
                    settingsViewModel: settingsViewModel
                )
            }
        }
    }
}

#Preview {
    HomeView(questionRepository: QuestionRepository())
}

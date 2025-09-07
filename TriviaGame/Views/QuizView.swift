import SwiftUI

struct QuizView: View {
    @StateObject private var gameViewModel: GameViewModel
    @State private var showingSummary = false
    
    init(questionRepository: QuestionRepository, settingsViewModel: SettingsViewModel) {
        let gameEngine = GameEngine(questionRepository: questionRepository)
        self._gameViewModel = StateObject(wrappedValue: GameViewModel(gameEngine: gameEngine, settingsViewModel: settingsViewModel))
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Progress Header
            VStack(spacing: 16) {
                HStack {
                    Text(gameViewModel.progressText)
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                }
                
                ProgressView(value: Double(gameViewModel.currentIndex + 1), total: 5)
                    .progressViewStyle(LinearProgressViewStyle(tint: .blue))
            }
            .padding(.horizontal, 24)
            .padding(.top, 20)
            
            Spacer()
            
            // Question Content
            if let question = gameViewModel.currentQuestion {
                VStack(spacing: 24) {
                    // Category and Difficulty Tags
                    HStack {
                        TagChip(question.question.category)
                        TagChip(question.question.difficulty.rawValue.capitalized, color: difficultyColor(question.question.difficulty))
                        Spacer()
                    }
                    .padding(.horizontal, 24)
                    
                    // Question Text
                    Text(question.question.text)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                        .accessibilityLabel("Question: \(question.question.text)")
                    
                    // Options
                    VStack(spacing: 12) {
                        ForEach(0..<question.shuffledOptions.count, id: \.self) { index in
                            OptionRow(
                                option: question.shuffledOptions[index],
                                index: index,
                                isSelected: gameViewModel.selectedAnswer == index,
                                isCorrect: nil
                            ) {
                                gameViewModel.selectOption(index)
                            }
                        }
                    }
                    .padding(.horizontal, 24)
                }
            }
            
            Spacer()
            
            // Next Button
            VStack {
                PrimaryButton(
                    gameViewModel.currentIndex < 4 ? "Next" : "Finish",
                    isEnabled: gameViewModel.canProceed
                ) {
                    if gameViewModel.currentIndex < 4 {
                        gameViewModel.nextQuestion()
                    } else {
                        gameViewModel.nextQuestion()
                        showingSummary = true
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
        .onAppear {
            gameViewModel.startGame()
        }
        .navigationDestination(isPresented: $showingSummary) {
            SummaryView(gameViewModel: gameViewModel)
        }
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func difficultyColor(_ difficulty: Difficulty) -> Color {
        switch difficulty {
        case .easy:
            return .green
        case .medium:
            return .orange
        case .hard:
            return .red
        }
    }
}

#Preview {
    NavigationStack {
        QuizView(
            questionRepository: QuestionRepository(),
            settingsViewModel: SettingsViewModel(questionRepository: QuestionRepository())
        )
    }
}

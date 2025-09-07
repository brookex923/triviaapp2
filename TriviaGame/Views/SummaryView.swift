import SwiftUI

struct SummaryView: View {
    @ObservedObject var gameViewModel: GameViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var showingHome = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Score Header
            VStack(spacing: 16) {
                Text("🎉")
                    .font(.system(size: 60))
                
                Text("Quiz Complete!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                VStack(spacing: 8) {
                    Text("You got")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    Text("\(gameViewModel.score.correct)/\(gameViewModel.score.total)")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .foregroundColor(scoreColor)
                    
                    Text("\(Int(gameViewModel.score.percentage))%")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(scoreColor)
                }
            }
            .padding(.top, 40)
            .padding(.horizontal, 24)
            
            Spacer()
            
            // Question Results
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(Array(gameViewModel.summaryItems.enumerated()), id: \.offset) { index, item in
                        QuestionResultCard(
                            questionNumber: index + 1,
                            item: item
                        )
                    }
                }
                .padding(.horizontal, 24)
            }
            
            Spacer()
            
            // Action Buttons
            VStack(spacing: 16) {
                PrimaryButton("Play Again") {
                    gameViewModel.restart()
                    dismiss()
                }
                
                Button("Back to Home") {
                    showingHome = true
                }
                .font(.headline)
                .foregroundColor(.blue)
                .padding()
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 40)
        }
        .navigationBarHidden(true)
        .fullScreenCover(isPresented: $showingHome) {
            HomeView(questionRepository: QuestionRepository())
        }
    }
    
    private var scoreColor: Color {
        let percentage = gameViewModel.score.percentage
        if percentage >= 80 {
            return .green
        } else if percentage >= 60 {
            return .orange
        } else {
            return .red
        }
    }
}

struct QuestionResultCard: View {
    let questionNumber: Int
    let item: SummaryItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Q\(questionNumber)")
                    .font(.headline)
                    .fontWeight(.bold)
                
                Spacer()
                
                Image(systemName: item.isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .foregroundColor(item.isCorrect ? .green : .red)
                    .font(.title2)
            }
            
            Text(item.questionText)
                .font(.body)
                .foregroundColor(.primary)
            
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Your answer:")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Text(item.chosenOption)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(item.isCorrect ? .green : .red)
                }
                
                HStack {
                    Text("Correct answer:")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Text(item.correctOption)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.green)
                }
            }
            
            HStack {
                TagChip(item.category)
                TagChip(item.difficulty.rawValue.capitalized, color: difficultyColor(item.difficulty))
                Spacer()
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray6))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(item.isCorrect ? Color.green.opacity(0.3) : Color.red.opacity(0.3), lineWidth: 1)
        )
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
    let gameEngine = GameEngine(questionRepository: QuestionRepository())
    let settingsViewModel = SettingsViewModel(questionRepository: QuestionRepository())
    let gameViewModel = GameViewModel(gameEngine: gameEngine, settingsViewModel: settingsViewModel)
    
    return SummaryView(gameViewModel: gameViewModel)
}

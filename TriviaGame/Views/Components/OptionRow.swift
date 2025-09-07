import SwiftUI

struct OptionRow: View {
    let option: String
    let index: Int
    let isSelected: Bool
    let isCorrect: Bool?
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text("\(index + 1).")
                    .font(.headline)
                    .foregroundColor(.primary)
                    .frame(width: 30, alignment: .leading)
                
                Text(option)
                    .font(.body)
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.blue)
                        .font(.title2)
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(backgroundColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(borderColor, lineWidth: 2)
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
        .accessibilityLabel("Option \(index + 1): \(option)")
        .accessibilityHint(isSelected ? "Selected" : "Tap to select")
    }
    
    private var backgroundColor: Color {
        if let isCorrect = isCorrect {
            return isCorrect ? Color.green.opacity(0.1) : Color.red.opacity(0.1)
        }
        return isSelected ? Color.blue.opacity(0.1) : Color.gray.opacity(0.05)
    }
    
    private var borderColor: Color {
        if let isCorrect = isCorrect {
            return isCorrect ? Color.green : Color.red
        }
        return isSelected ? Color.blue : Color.gray.opacity(0.3)
    }
}

#Preview {
    VStack(spacing: 12) {
        OptionRow(option: "Option 1", index: 0, isSelected: true, isCorrect: nil) { }
        OptionRow(option: "Option 2", index: 1, isSelected: false, isCorrect: true) { }
        OptionRow(option: "Option 3", index: 2, isSelected: false, isCorrect: false) { }
    }
    .padding()
}

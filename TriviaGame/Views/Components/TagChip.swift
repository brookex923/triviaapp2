import SwiftUI

struct TagChip: View {
    let text: String
    let color: Color
    
    init(_ text: String, color: Color = .blue) {
        self.text = text
        self.color = color
    }
    
    var body: some View {
        Text(text)
            .font(.caption)
            .fontWeight(.medium)
            .foregroundColor(color)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(color.opacity(0.1))
            )
            .overlay(
                Capsule()
                    .stroke(color, lineWidth: 1)
            )
    }
}

#Preview {
    HStack {
        TagChip("Science")
        TagChip("Easy", color: .green)
        TagChip("Hard", color: .red)
    }
}

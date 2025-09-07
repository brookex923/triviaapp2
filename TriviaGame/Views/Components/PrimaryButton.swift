import SwiftUI

struct PrimaryButton: View {
    let title: String
    let action: () -> Void
    let isEnabled: Bool
    
    init(_ title: String, isEnabled: Bool = true, action: @escaping () -> Void) {
        self.title = title
        self.action = action
        self.isEnabled = isEnabled
    }
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(isEnabled ? Color.blue : Color.gray)
                )
        }
        .disabled(!isEnabled)
        .accessibilityLabel(title)
    }
}

#Preview {
    VStack(spacing: 20) {
        PrimaryButton("Start Game") { }
        PrimaryButton("Disabled Button", isEnabled: false) { }
    }
    .padding()
}

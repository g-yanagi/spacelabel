import SwiftUI

struct OverlayView: View {
    let spaceName: String

    var body: some View {
        Text(spaceName)
            .font(.system(size: 48, weight: .bold, design: .rounded))
            .foregroundColor(.white)
            .padding(.horizontal, 120)
            .padding(.vertical, 20)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.black.opacity(0.6))
            )
    }
}

import SwiftUI
import SlideKit

@Slide
struct SlideKitSlide: View {
    var body: some View {
        HStack(spacing: 90) {
            Text("mtj0928/SlideKit")
                .font(.system(size: 48, weight: .semibold))
            Image(.slideKitGitHub)
                .resizable()
                .scaledToFit()
                .clipShape(.rect(cornerRadius: 32))
                .shadow(radius: 26)
        }
        .padding(60)
    }
}

#Preview {
    SlidePreview {
        SlideKitSlide()
    }
}

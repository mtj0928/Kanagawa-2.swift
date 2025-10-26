import SwiftUI
import SlideKit

@Slide
struct SlideGenSlide: View {
    var body: some View {
        HStack(spacing: 90) {
            Text("mtj0928/SlideGen")
                .font(.system(size: 48, weight: .semibold))
            Image(.slideGen)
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
        SlideGenSlide()
    }
}

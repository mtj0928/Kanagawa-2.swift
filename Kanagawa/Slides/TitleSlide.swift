import SwiftUI
import SlideKit

@Slide
struct TitleSlide: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 32) {
            Text("SlideKitでスライドを作ろう")
                .font(.system(size: 120, weight: .bold))
            Text("matsuji / まつじ")
                .font(.system(size: 62, weight: .bold))
        }
        .foregroundStyle(.white)
        .padding(48)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .background(.blue.gradient)
        .allowsHitTesting(false)
    }

    var shouldHideIndex: Bool { true }
}

#Preview {
    SlidePreview {
        TitleSlide()
    }
}

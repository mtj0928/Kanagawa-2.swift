import SlideKit
import SwiftUI

@Slide
struct LargeTextSlide: View {
    let title: String

    init(_ title: String) {
        self.title = title
    }

    var body: some View {
        Text(title)
            .font(.system(size: 108, weight: .bold))
            .multilineTextAlignment(.center)
            .padding(32)
    }

    var shouldHideIndex: Bool {
        true
    }
}

@Slide
struct TextSlide: View {
    let title: String

    init(_ title: String) {
        self.title = title
    }

    var body: some View {
        Text(title)
            .font(.system(size: 82, weight: .bold))
            .multilineTextAlignment(.center)
            .padding(32)
    }

    var shouldHideIndex: Bool {
        true
    }
}

#Preview {
    SlidePreview {
        LargeTextSlide("大きな文字のスライド大きな文字のスライド大きな文字のスライド")
    }
}

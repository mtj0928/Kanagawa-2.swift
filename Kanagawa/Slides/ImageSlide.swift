import SlideKit
import SwiftUI

@Slide
struct ImageSlide: View {
    var image: () -> Image
    var needShadow: Bool

    init(
        image: @escaping @autoclosure () -> Image,
        needShadow: Bool = true
    ) {
        self.image = image
        self.needShadow = needShadow
    }

    var body: some View {
        let baseView = image()
            .resizable()
            .scaledToFit()
            .clipShape(.rect(cornerRadius: 32))
            .padding(120)
        if needShadow {
            baseView
                .shadow(radius: 26)
        } else {
            baseView
        }
    }
}

#Preview {
    SlidePreview {
        ImageSlide(image: Image(.sample))
    }
}

import SwiftUI
import SlideKit

@Slide
struct ThemeSampleSlide: View {
    var body: some View {
        HeaderSlide("Title") {
            Item("Item 1")
            Item("Item 2")
        }
        .headerSlideStyle(SampleHeaderSlideStyle())
    }
}

struct SampleHeaderSlideStyle: HeaderSlideStyle {
    func makeBody(configuration: Configuration) -> some View {
        GeometryReader { proxy in
            HStack(spacing: 62) {
                configuration.header
                    .font(.system(size: 64, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: proxy.size.width / 3, height: proxy.size.height)
                    .background(.red)
                VStack(alignment: .leading) {
                    configuration.content
                }
            }
        }
    }
}

#Preview {
    SlidePreview {
        ThemeSampleSlide()
    }
}

import SwiftUI
import SlideKit

@Slide
struct ThemeIntroSlide: View {
    var body: some View {
        HeaderSlide("HeaderSlideのデザイン") {
            Item("HeaderSlideを使うと簡単に箇条書きを表現できるものの...")
            Item("デザインが今見てるこれしか選べないのは微妙。")
            Item("やはりデザインでも個性を出したい...！")
                .foregroundStyle(.red)
        }
    }
}

#Preview {
    SlidePreview {
        ThemeIntroSlide()
    }
}

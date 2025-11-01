import SwiftUI
import SlideKit

@Slide
struct ThemeIntroSlide: View {
    var body: some View {
        HeaderSlide("HeaderSlideのデザイン") {
            Item("HeaderSlideを使うと簡単に箇条書きを表現できますが")
            Item("デザインが今見てるこれしか選べないのは微妙ですよね")
            Item("やはりデザインでも個性を出したい...！")
        }
    }
}

#Preview {
    SlidePreview {
        ThemeIntroSlide()
    }
}

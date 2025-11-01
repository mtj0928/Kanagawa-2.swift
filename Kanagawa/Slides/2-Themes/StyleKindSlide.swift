import SwiftUI
import SlideKit

@Slide
struct StyleKindSlide: View {
    var body: some View {
        HeaderSlide("編集できるものはさまざま") {
            Item("箇条書きのスタイル (`ItemStyle`)")
            Item("ページ番号のスタイル (`IndexStyle`)")
            Item("スライド全体のスタイル (`SlideStyle`)")
        }
    }
}

#Preview {
    SlidePreview {
        StyleKindSlide()
    }
}

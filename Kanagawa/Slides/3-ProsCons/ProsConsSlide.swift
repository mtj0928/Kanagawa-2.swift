import SwiftUI
import SlideKit
import Observation

@Slide
struct ProsSlide: View {
    var body: some View {
        HeaderSlide("SlideKitの良いところ") {
            VStack(alignment: .leading, spacing: 60) {
                Item("スライドの中にデモを埋め込み、シームレスにデモができる") {
                    Item("ピアノのUIをスライドに配置")
                    Item("カメラでのリアルタイムな撮影")
                }

                Item("インタラクティブなスライドが作れる")
                Item("同じスライドを使い回せる")
                Item("実装すれば大抵なんでもできる")
            }
        }
    }
}

@Slide
struct ConsSlide: View {
    var body: some View {
        HeaderSlide("ここが辛いよSlideKit") {
            Item("正直SwiftUIでスライドを作るのが大変すぎる")
            Item("これに尽きる")
            Item("図形を多用する時、Path書くのがだるすぎる")
        }
    }
}

#Preview("Pros") {
    SlidePreview {
        ProsSlide()
    }
}

#Preview("Cons") {
    SlidePreview {
        ConsSlide()
    }
}

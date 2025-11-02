import SwiftUI
import SlideKit
import SwiftSyntaxInk

@Slide
struct CodeSlide: View {
    var title: String
    var code: String
    var shouldHideIndex: Bool = false

    var body: some View {
        GeometryReader { proxy in
            ScrollView {
                Code(code)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .lineSpacing(12)
                    .frame(maxHeight: .infinity)
                    .padding(.top, 32)
                    .frame(minHeight: proxy.size.height - proxy.safeAreaInsets.top)
            }
        }
        .safeAreaBar(edge: .top) {
            Text(title)
                .font(.system(size: 48, weight: .bold))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, 32)
        }
        .frame(maxHeight: .infinity)
        .padding(.horizontal, 48)
    }
}

#Preview {
    SlidePreview {
        CodeSlide(
            title: "AAA",
            code: """
            let foo = Foo()
            let bar = Bar()
            """
        )
    }
}

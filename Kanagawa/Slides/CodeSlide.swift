import SwiftUI
import SlideKit
import SwiftSyntaxInk

@Slide
struct CodeSlide: View {
    var title: String
    var code: String

    var body: some View {
        VStack(spacing: 0) {
            Text(title)
                .font(.system(size: 48, weight: .bold))
                .frame(maxWidth: .infinity, alignment: .leading)

            Code(code)
                .frame(maxWidth: .infinity, alignment: .leading)
                .lineSpacing(12)
                .frame(maxHeight: .infinity)
        }
        .padding(.horizontal, 48)
        .padding(.vertical, 32)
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

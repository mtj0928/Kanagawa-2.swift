import SwiftUI
import SlideKit

@Slide
struct PresentationSlide: View {
    var body: some View {
        Text("Hello, World!")
    }

    var script: String {
        """
        SlideKitでは発表者ノートが実装されています。
        発表者は手元でノートを確認することができます。
        """
    }
}

#Preview {
    SlidePreview {
        PresentationSlide()
    }
}

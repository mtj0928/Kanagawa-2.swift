import SwiftUI
import SlideKit

@Slide
struct PresenterWindowTitleSlide: View {
    var body: some View {
        Text("発表者ノート")
            .font(.system(size: 82, weight: .bold))
            .multilineTextAlignment(.center)
            .padding(32)
    }

    var script: String {
        """
        次は発表者ノートです。
        実はSlideKitには聴き手には見えない、発表者ノートの機能があるんです。
        """
    }

    var shouldHideIndex: Bool { true }
}

#Preview {
    SlidePreview {
        PresenterWindowTitleSlide()
    }
}

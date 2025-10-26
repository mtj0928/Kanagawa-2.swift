import SwiftUI
import SlideKit

@Slide
struct SlideGenUsage: View {
    var body: some View {
        Text("`$ slidegen kanagawa-2 --platform macOS`")
            .font(.system(size: 60, weight: .semibold))
            .padding(48)
            .background(.gray.opacity(0.2))
            .clipShape(.rect(cornerRadius: 32))
    }
}

#Preview {
    SlidePreview {
        SlideGenUsage()
    }
}

import SwiftUI
import SlideKit

@Slide
struct DemoStartSlide: View {
    enum Substep: Int, PhasedState {
        case initial, second
    }

    @Phase var substep: Substep

    var body: some View {
        ImageSlide(image: Image(.kanagawa2))
            .overlay {
                if $substep.after(.second) {
                    Text("`⌘R`")
                        .foregroundStyle(.white)
                        .font(.system(size: 60, weight: .bold, design: .monospaced))
                        .padding(.vertical, 16)
                        .padding(.horizontal, 32)
                        .background(.black.opacity(0.5))
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                }
            }
    }
}

#Preview {
    SlidePreview {
        DemoStartSlide()
    }
}

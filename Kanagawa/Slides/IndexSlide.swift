import SwiftUI
import SlideKit

@Slide
struct IndexSlide: View {
    enum Substep: Int, PhasedState {
        case initial, first
    }

    @Phase var substep: Substep
    var resolver: (Substep) -> IndexSlideView.Substep? = {
        switch $0 {
        case .initial: nil
        case .first: .first
        }
    }

    var body: some View {
        IndexSlideView(substep: resolver(substep))
            .animation(.default, value: substep)
    }

    var shouldHideIndex: Bool { true }
}

struct IndexSlideView: View {
    enum Substep: Int {
        case first, second, third
    }

    var substep: Substep?

    var body: some View {
        VStack(alignment: .leading, spacing: 48) {
            Text("\(index(1)) SlideKitの基本を学ぼう")
                .opacity(enable(.first) ? 1 : 0.3)
                .scaleEffect(scale(.first), anchor: .leading)

            Text("\(index(2)) テーマを作ろう")
                .opacity(enable(.second) ? 1 : 0.3)
                .scaleEffect(scale(.second), anchor: .leading)

            Text("\(index(3)) SlideKitの良いところ、辛いところ")
                .opacity(enable(.third) ? 1 : 0.3)
                .scaleEffect(scale(.third), anchor: .leading)
        }
        .font(.system(size: 72, weight: .bold))
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(32)
    }

    func index(_ index: Int) -> Text {
        Text(Image(systemName: "\(index).circle.fill"))
            .foregroundStyle(.tint)
    }

    func enable(_ targetStep: Substep) -> Bool {
        substep == nil || substep == targetStep
    }

    func scale(_ targetStep: Substep) -> CGSize {
        substep == targetStep ? CGSize(width: 1.1, height: 1.1) : CGSize(width: 1, height: 1)
    }
}

#Preview {
    SlidePreview {
        IndexSlide()
    }
}

import SwiftUI
import SlideKit

@Slide
struct SubstepSlide: View {
    enum Substep: Int, PhasedState {
        case first, second, third, fourth
        static var initial: Self { .first }
    }

    @Phase var substep: Substep

    var body: some View {
        VStack(alignment: .leading) {
            Text("SlideKitでは")
            if substep.isAfter(.second) {
                Text("1つのスライドを")
            }
            if substep.isAfter(.third) {
                Text("段階的に表示できる。")
            }

            if substep.isAfter(.fourth) {
                Text("まさにこのスライドのように！")
                    .bold()
                    .foregroundStyle(.red)
            }
        }
        .font(.system(size: 108, weight: .bold))
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 48)
        .headerSlideStyle(CustomHeaderStyle())
        .animation(.default, value: substep)
    }
}

struct CustomHeaderStyle: HeaderSlideStyle {
    func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading) {
            configuration.header
                .font(.system(size: 40, weight: .bold))
            VStack(alignment: .leading, spacing: 48) {
                configuration.content
            }
            .frame(maxHeight: .infinity)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .padding(.horizontal, 48)
        .padding(.vertical, 32)
    }
}

#Preview {
    SlidePreview {
        SubstepSlide()
    }
}

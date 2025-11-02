import SwiftUI
import SlideKit

@Slide
struct PageSlide: View {
    enum Substep: Int, PhasedState {
        case initial, second
    }

    @Phase var substep: Substep

    var body: some View {
        let code = substep == .initial ? "" : """
            @Slide
            struct SampleSlide: View {
                var body: some View { ... }
            
                var shouldHideIndex: Bool { 
                    false // デフォルトはtrue
                }
            }
            """
        CodeSlide(
            title: "ページ番号の表示/非表示ができる",
            code: code
        )
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .overlay(alignment: .bottom) {
            Path { path in
                path.move(to: CGPoint(x: 60, y: 0))
                path.addLine(to: CGPoint(x: 60, y: 120))
                path.move(to: CGPoint(x: 60, y: 120))

                path.addLine(
                    to: CGPoint(
                        x: 60 - 20,
                        y: 120 - 40
                    )
                )

                path.move(to: CGPoint(x: 60, y: 120))
                path.addLine(
                    to: CGPoint(
                        x: 60 + 20,
                        y: 120 - 40
                    )
                )
            }
            .stroke(style: StrokeStyle(lineWidth: 8, lineCap: .round, lineJoin: .round))
            .foregroundStyle(.red)
            .frame(width: 120, height: 120)
            .padding(60)
        }
    }
}

struct CustomPageIndex: IndexStyle {
    func makeBody(configuration: Configuration) -> some View {
        Text("\(configuration.slideIndexController.currentIndex)")
            .foregroundColor(.gray)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
            .font(.system(size: 30))
            .padding()
    }
}

#Preview {
    SlidePreview {
        PageSlide()
    }
    .indexStyle(CustomPageIndex())
}

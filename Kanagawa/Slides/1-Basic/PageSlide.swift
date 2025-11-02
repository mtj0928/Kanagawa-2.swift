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
        .overlay(alignment: .bottomTrailing) {
            Path { path in
                path.move(to: .zero)
                path.addLine(to: CGPoint(x: 120, y: 120))
                path.move(to: CGPoint(x: 120, y: 120))

                let baseAngle = Double.pi * 3 / 4
                let diffAngle = Double.pi * 1 / 6
                path.addLine(to: CGPoint(x: 120 + 40 * cos(baseAngle - diffAngle), y: 120 - 40 * sin(baseAngle - diffAngle)))

                path.move(to: CGPoint(x: 120, y: 120))
                path.addLine(to: CGPoint(x: 120 + 40 * cos(baseAngle + diffAngle), y: 120 - 40 * sin(baseAngle + diffAngle)))
            }
            .stroke(style: StrokeStyle(lineWidth: 8, lineCap: .round, lineJoin: .round))
            .foregroundStyle(.red)
            .frame(width: 120, height: 120)
            .padding(60)
        }
    }
}

#Preview {
    SlidePreview {
        PageSlide()
    }
}

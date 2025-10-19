import SwiftUI
import SlideKit

@Slide
struct UsersSlide: View {
    @State var isShown = false

    var body: some View {
        ZStack {
            Group {
                if isShown {
                    CircleImage(text: "あきどん", Image(.akidon))
                        .offset(x: 420, y: -300)
                    CircleImage(text: "かっくん", Image(.fromkk))
                        .offset(x: -520, y: -30)
                    CircleImage(text: "すぎー", Image(.sugiy))
                        .offset(x: 120, y: 270)
                }
            }
            .frame(width: 400)
            .shadow(color: .black.opacity(0.2), radius: 32, x: 16, y: 16)
            .transition(.asymmetric(insertion: .scale, removal: .identity))
        }
        .animation(.spring(Spring(bounce: 0.4)), value: isShown)
        .onAppear {
            isShown = true
        }
    }
}

struct CircleImage: View {
    var text: String
    var image: () -> Image

    init(text: String, _ image: @escaping @autoclosure () -> Image) {
        self.text = text
        self.image = image
    }

    var body: some View {
        VStack {
            image()
                .resizable()
                .scaledToFit()
                .clipShape(.circle)
            Text(text)
                .font(.system(size: 40, weight: .bold))
        }
    }
}

#Preview {
    SlidePreview {
        UsersSlide()
    }
}

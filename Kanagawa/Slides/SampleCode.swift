//import SwiftUI
//import SlideKit
//
//@Slide
//struct SampleCode: View {
//    enum Substep: Int, PhasedState {
//        case initial, macro, header, item, subitem
//    }
//
//    @Phase var substep: Substep
//
//    var body: some View {
//        CodeSlide(code: """
//            \(substep.isAfter(.macro) ? "@Slide" : "")
//            struct SampleSlide: View {
//                var body: some View {
//                    \(substep.isAfter(.header) ? "HeaderSlide(\"ヘッダー\") {" : "")
//                        \(substep.isAfter(.item) ? "Item(\"アイテム\")" : "")
//                        \(substep.isAfter(.item) ? "Item(\"アイテム\")" : "")
//                        \(substep.isAfter(.subitem) ? "Item(\"アイテム\") {" : "" )
//                        \(substep.isAfter(.subitem) ? "    Item(\"サブアイテム\", accessory: .number(1))" : "" )
//                        \(substep.isAfter(.subitem) ? "    Item(\"サブアイテム\", accessory: .number(2))" : "" )
//                        \(substep.isAfter(.subitem) ? "}" : "" )
//                    \(substep.isAfter(.header) ? "}" : "")
//                }
//            }
//            """)
//    }
//}
//
//#Preview {
//    SlidePreview {
//        SampleCode()
//    }
//}
